import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:share_plus/share_plus.dart';
import '../l10n/app_localizations.dart';
import 'dart:convert';
import 'dart:io';
import '../services/config_manager.dart';
import '../domain/model.dart';
import '../main.dart';

class ConfigPage extends StatefulWidget {
  const ConfigPage({super.key});

  @override
  State<ConfigPage> createState() => _ConfigPageState();
}

class _ConfigPageState extends State<ConfigPage> {
  List<ConfigInfo> _configs = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadConfigs();
  }

  Future<void> _loadConfigs() async {
    try {
      final configs = await ConfigManager.getAvailableConfigs();
      
      setState(() {
        _configs = configs.where((c) => !c.isDefault && !c.isBuiltIn).toList();
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _loading = false;
      });
      final l10n = AppLocalizations.of(context)!;
      _showError(l10n.errorLoadingConfigs(details: _formatConfigError(e, l10n)));
    }
  }

  String _formatConfigError(Object error, AppLocalizations l10n) {
    if (error is ConfigException) {
      switch (error.code) {
        case ConfigManager.errorInvalidJson:
          return l10n.invalidJsonError(details: error.details ?? '');
        case ConfigManager.errorMissingDifficulties:
          return l10n.configMissingDifficultyError;
        case ConfigManager.errorMissingEvents:
          return l10n.configMissingEventsError;
        case ConfigManager.errorDeleteDefault:
          return l10n.deleteDefaultConfigError;
        default:
          return error.details ?? error.code;
      }
    }
    return error.toString();
  }

  String _configDisplayName(ConfigInfo config, AppLocalizations l10n) {
    if (config.isDefault) {
      return l10n.defaultConfigLabel;
    }
    if (config.isBuiltIn) {
      return _builtInDisplayName(config.id, l10n);
    }
    return config.name;
  }

  String _builtInDisplayName(String configId, AppLocalizations l10n) {
    switch (configId) {
      case 'intro':
        return l10n.trackIntroName;
      case 'standard_a':
        return l10n.trackStandardAName;
      case 'standard_b':
        return l10n.trackStandardBName;
      case 'hard_a':
        return l10n.trackHardAName;
      case 'hard_b':
        return l10n.trackHardBName;
      case 'extreme':
        return l10n.trackExtremeName;
      default:
        return configId;
    }
  }

  Future<void> _importConfig() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );

      if (result != null) {
        final file = File(result.files.single.path!);
        final content = await file.readAsString();
        
        // Validar JSON
        final jsonData = json.decode(content);
        GameConfig.fromJson(jsonData);
        
        // Mostrar diálogo para nombre
        final name = await _showNameDialog();
        if (name != null && name.isNotEmpty) {
          await ConfigManager.saveConfig(name, content);
          _loadConfigs();
          _showSuccess(l10n.configImportedMessage(name: name));
        }
      }
    } catch (e) {
      _showError(l10n.errorImportingConfig(details: _formatConfigError(e, l10n)));
    }
  }

  Future<void> _exportConfig(ConfigInfo config) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final content = await ConfigManager.getConfigContent(
        config.id,
        locale: Localizations.localeOf(context),
      );
      final displayName = _configDisplayName(config, l10n);
      final exportName = displayName.replaceAll(' ', '_');
      final file = XFile.fromData(
        utf8.encode(content),
        name: '$exportName.json',
        mimeType: 'application/json',
      );
      
      await Share.shareXFiles(
        [file],
        text: l10n.shareConfigMessage(name: displayName),
      );
    } catch (e) {
      _showError(l10n.errorExportingConfig(details: _formatConfigError(e, l10n)));
    }
  }

  Future<void> _deleteConfig(ConfigInfo config) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _showConfirmDialog(
      l10n.confirmDialogTitle,
      l10n.confirmDeleteMessage(name: config.name),
    );
    
    if (confirmed) {
      try {
        await ConfigManager.deleteConfig(config.id);
        _loadConfigs();
        _showSuccess(l10n.configDeletedMessage);
      } catch (e) {
        _showError(l10n.errorDeletingConfig(details: _formatConfigError(e, l10n)));
      }
    }
  }

  Future<String?> _showNameDialog() async {
    String? name;
    final l10n = AppLocalizations.of(context)!;
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.nameDialogTitle),
        content: TextField(
          onChanged: (value) => name = value,
          decoration: InputDecoration(
            hintText: l10n.nameDialogHint,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancelButton),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, name),
            child: Text(l10n.saveButton),
          ),
        ],
      ),
    );
  }

  Future<bool> _showConfirmDialog(String title, String message) async {
    final l10n = AppLocalizations.of(context)!;
    return await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancelButton),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.confirmButton),
          ),
        ],
      ),
    ) ?? false;
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: const Color(0xFFB71C1C),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: const Color(0xFF2E7D32),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final appState = MistbornApp.of(context);
    final localeOverride = appState?.localeOverride;
    final supportedLocaleCodes = AppLocalizations.supportedLocales
        .map((locale) => locale.languageCode)
        .toSet();
    final selectedLocale = (localeOverride != null &&
            supportedLocaleCodes.contains(localeOverride.languageCode))
        ? localeOverride
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.configPageTitle),
        backgroundColor: const Color(0xFF424242),
      ),
      backgroundColor: const Color(0xFF121212),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Botón de importar
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _importConfig,
                      icon: const Icon(Icons.file_upload),
                      label: Text(l10n.importConfigButton),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFB71C1C),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Selector de idioma
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C2C2C),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFF2F4F4F), width: 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.languageSectionTitle,
                          style: const TextStyle(
                            color: Color(0xFFFFB300),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        DropdownButtonHideUnderline(
                          child: DropdownButton<Locale?>(
                            value: selectedLocale,
                            dropdownColor: const Color(0xFF2C2C2C),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                            icon: const Icon(
                              Icons.arrow_drop_down,
                              color: Color(0xFFFFB300),
                            ),
                            items: [
                              DropdownMenuItem(
                                value: null,
                                child: Text(l10n.languageAutoOption),
                              ),
                              DropdownMenuItem(
                                value: const Locale('es'),
                                child: Text(l10n.languageSpanishOption),
                              ),
                              DropdownMenuItem(
                                value: const Locale('en'),
                                child: Text(l10n.languageEnglishOption),
                              ),
                              DropdownMenuItem(
                                value: const Locale('nl'),
                                child: Text(l10n.languageDutchOption),
                              ),
                            ],
                            onChanged: (locale) async {
                              await appState?.setLocaleOverride(locale);
                              if (mounted) {
                                setState(() {});
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Título
                  Text(
                    l10n.availableConfigsTitle,
                    style: const TextStyle(
                      color: Color(0xFFFFB300),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Lista de configuraciones
                  Expanded(
                    child: _configs.isEmpty
                        ? Center(
                            child: Text(
                              l10n.noCustomConfigsMessage,
                              style: const TextStyle(
                                color: Colors.white54,
                                fontSize: 14,
                                fontStyle: FontStyle.italic,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          )
                        : ListView.builder(
                            itemCount: _configs.length,
                            itemBuilder: (context, index) {
                              final config = _configs[index];

                              return Card(
                                color: const Color(0xFF424242),
                                margin: const EdgeInsets.only(bottom: 8),
                                child: ListTile(
                                  leading: const Icon(
                                    Icons.description,
                                    color: Color(0xFFFFB300),
                                  ),
                                  title: Text(
                                    _configDisplayName(config, l10n),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                  subtitle: Text(
                                    l10n.customConfigLabel,
                                    style: const TextStyle(color: Colors.grey),
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        onPressed: () => _exportConfig(config),
                                        icon: const Icon(Icons.share, color: Colors.blue),
                                        tooltip: l10n.exportTooltip,
                                      ),
                                      IconButton(
                                        onPressed: () => _deleteConfig(config),
                                        icon: const Icon(Icons.delete, color: Colors.red),
                                        tooltip: l10n.deleteTooltip,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }
}
