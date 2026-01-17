import 'dart:convert';
import 'dart:io';
import 'dart:ui';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import '../domain/model.dart';

class ConfigException implements Exception {
  final String code;
  final String? details;

  const ConfigException(this.code, {this.details});

  @override
  String toString() => details ?? code;
}

class ConfigInfo {
  final String id;
  final String name;
  final bool isDefault;
  final bool isBuiltIn;
  final DateTime? dateAdded;

  ConfigInfo({
    required this.id,
    required this.name,
    required this.isDefault,
    this.isBuiltIn = false,
    this.dateAdded,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'isDefault': isDefault,
    'isBuiltIn': isBuiltIn,
    'dateAdded': dateAdded?.toIso8601String(),
  };

  factory ConfigInfo.fromJson(Map<String, dynamic> json) => ConfigInfo(
    id: json['id'],
    name: json['name'],
    isDefault: json['isDefault'],
    isBuiltIn: json['isBuiltIn'] ?? false,
    dateAdded: json['dateAdded'] != null ? DateTime.parse(json['dateAdded']) : null,
  );
}

class ConfigManager {
  static const String _configsFileName = 'configs_info.json';
  static const String _activeConfigFileName = 'active_config.txt';
  static const String _defaultConfigId = 'default';
  static const String errorInvalidJson = 'invalid_json';
  static const String errorMissingDifficulties = 'missing_difficulties';
  static const String errorMissingEvents = 'missing_events';
  static const String errorDeleteDefault = 'delete_default';

  static const List<Map<String, String>> _builtInConfigs = [
    {'id': 'intro', 'assetBase': 'assets/dominance_track_intro'},
    {'id': 'standard_a', 'assetBase': 'assets/dominance_track_standard_a'},
    {'id': 'standard_b', 'assetBase': 'assets/dominance_track_standard_b'},
    {'id': 'hard_a', 'assetBase': 'assets/dominance_track_hard_a'},
    {'id': 'hard_b', 'assetBase': 'assets/dominance_track_hard_b'},
    {'id': 'extreme', 'assetBase': 'assets/dominance_track_extreme'},
  ];

  static bool isBuiltInConfigId(String id) {
    return _builtInConfigs.any((config) => config['id'] == id);
  }

  static bool isDefaultConfigId(String id) => id == _defaultConfigId;

  static bool isCustomConfigId(String id) {
    return !isDefaultConfigId(id) && !isBuiltInConfigId(id);
  }

  static String _defaultConfigAsset(Locale? locale) {
    switch (locale?.languageCode) {
      case 'en':
        return 'assets/dominance_config_en.json';
      case 'nl':
        return 'assets/dominance_config_nl.json';
      default:
        return 'assets/dominance_config.json';
    }
  }

  static String _builtInConfigAsset(String configId, Locale? locale) {
    final entry = _builtInConfigs.firstWhere(
      (config) => config['id'] == configId,
      orElse: () => {},
    );
    final base = entry['assetBase'];
    if (base == null) {
      return _defaultConfigAsset(locale);
    }
    switch (locale?.languageCode) {
      case 'en':
        return '${base}_en.json';
      case 'nl':
        return '${base}_nl.json';
      default:
        return '${base}_es.json';
    }
  }

  static Future<Directory> _getConfigsDirectory() async {
    final appDir = await getApplicationDocumentsDirectory();
    final configDir = Directory('${appDir.path}/dominance_configs');
    if (!await configDir.exists()) {
      await configDir.create(recursive: true);
    }
    return configDir;
  }

  static Future<List<ConfigInfo>> getAvailableConfigs() async {
    try {
      final configDir = await _getConfigsDirectory();
      final configsFile = File('${configDir.path}/$_configsFileName');
      
      List<ConfigInfo> configs = [];
      
      // Siempre incluir la configuración por defecto
      configs.add(ConfigInfo(
        id: _defaultConfigId,
        name: _defaultConfigId,
        isDefault: true,
        isBuiltIn: true,
      ));

      for (final builtIn in _builtInConfigs) {
        configs.add(ConfigInfo(
          id: builtIn['id'] ?? '',
          name: builtIn['id'] ?? '',
          isDefault: false,
          isBuiltIn: true,
        ));
      }

      if (await configsFile.exists()) {
        final content = await configsFile.readAsString();
        final List<dynamic> configsJson = json.decode(content);
        
        for (var configJson in configsJson) {
          configs.add(ConfigInfo.fromJson(configJson));
        }
      }

      return configs;
    } catch (e) {
      // En caso de error, al menos devolver la configuración por defecto
      return [ConfigInfo(
        id: _defaultConfigId,
        name: _defaultConfigId,
        isDefault: true,
        isBuiltIn: true,
      )];
    }
  }

  static Future<void> _saveConfigsList(List<ConfigInfo> configs) async {
    final configDir = await _getConfigsDirectory();
    final configsFile = File('${configDir.path}/$_configsFileName');
    
    // Solo guardar las configuraciones no predeterminadas
    final customConfigs = configs.where((c) => !c.isDefault && !c.isBuiltIn).toList();
    final configsJson = customConfigs.map((c) => c.toJson()).toList();
    
    await configsFile.writeAsString(json.encode(configsJson));
  }

  static Future<String> saveConfig(String name, String content) async {
    try {
      // Validar que el JSON sea válido
      final jsonData = json.decode(content);
      final config = GameConfig.fromJson(jsonData);
      
      // Validar que tenga al menos una dificultad y eventos
      if (config.difficulties.isEmpty) {
        throw const ConfigException(errorMissingDifficulties);
      }
      if (config.events.isEmpty) {
        throw const ConfigException(errorMissingEvents);
      }
    } catch (e) {
      if (e is ConfigException) rethrow;
      throw ConfigException(errorInvalidJson, details: e.toString());
    }
    
    final configDir = await _getConfigsDirectory();
    final configId = DateTime.now().millisecondsSinceEpoch.toString();
    final configFile = File('${configDir.path}/$configId.json');
    
    await configFile.writeAsString(content);
    
    // Actualizar la lista de configuraciones
    final configs = await getAvailableConfigs();
    configs.add(ConfigInfo(
      id: configId,
      name: name,
      isDefault: false,
      dateAdded: DateTime.now(),
    ));
    
    await _saveConfigsList(configs);
    
    return configId;
  }

  static Future<String> getConfigContent(String configId, {Locale? locale}) async {
    if (configId == _defaultConfigId) {
      // Cargar la configuración por defecto desde assets
      return await rootBundle.loadString(_defaultConfigAsset(locale));
    } else if (isBuiltInConfigId(configId)) {
      return await rootBundle.loadString(_builtInConfigAsset(configId, locale));
    } else {
      // Cargar configuración personalizada
      final configDir = await _getConfigsDirectory();
      final configFile = File('${configDir.path}/$configId.json');
      return await configFile.readAsString();
    }
  }

  static Future<GameConfig> loadConfig(String configId, {Locale? locale}) async {
    final content = await getConfigContent(configId, locale: locale);
    final jsonData = json.decode(content);
    return GameConfig.fromJson(jsonData);
  }

  static Future<void> deleteConfig(String configId) async {
    if (configId == _defaultConfigId || isBuiltInConfigId(configId)) {
      throw const ConfigException(errorDeleteDefault);
    }

    final configDir = await _getConfigsDirectory();
    final configFile = File('${configDir.path}/$configId.json');
    
    if (await configFile.exists()) {
      await configFile.delete();
    }

    // Actualizar la lista de configuraciones
    final configs = await getAvailableConfigs();
    configs.removeWhere((c) => c.id == configId);
    await _saveConfigsList(configs);

    // Si era la configuración activa, cambiar a la por defecto
    final activeId = await getActiveConfigId();
    if (activeId == configId) {
      await setActiveConfig(_defaultConfigId);
    }
  }

  static Future<String> getActiveConfigId() async {
    try {
      final configDir = await _getConfigsDirectory();
      final activeFile = File('${configDir.path}/$_activeConfigFileName');
      
      if (await activeFile.exists()) {
        return await activeFile.readAsString();
      }
    } catch (e) {
      // En caso de error, usar la configuración por defecto
    }
    
    return _defaultConfigId;
  }

  static Future<void> setActiveConfig(String configId) async {
    final configDir = await _getConfigsDirectory();
    final activeFile = File('${configDir.path}/$_activeConfigFileName');
    await activeFile.writeAsString(configId);
  }

  static Future<GameConfig> loadActiveConfig({Locale? locale}) async {
    final activeId = await getActiveConfigId();
    return await loadConfig(activeId, locale: locale);
  }
}
