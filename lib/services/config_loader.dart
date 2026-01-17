import 'config_manager.dart';
import '../domain/model.dart';
import 'dart:ui';

Future<GameConfig> loadGameConfig({Locale? locale}) async {
  return await ConfigManager.loadActiveConfig(locale: locale);
}

