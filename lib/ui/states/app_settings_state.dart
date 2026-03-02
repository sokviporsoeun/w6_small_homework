import 'package:flutter/material.dart';

import '../../data/repositories/settings/app_settings_repository.dart';
import '../../model/settings/app_settings.dart';

class AppSettingsState extends ChangeNotifier {
  final AppSettingsRepository repository;

  AppSettingsState(this.repository);

  AppSettings _settings = AppSettings(themeColor: ThemeColor.blue);

  AppSettings get settings => _settings;

  Future<void> load() async {
    _settings = await repository.load();
    notifyListeners();
  }

  Future<void> updateTheme(ThemeColor themeColor) async {
    _settings = AppSettings(themeColor: themeColor);
    await repository.save(_settings);
    notifyListeners();
  }
}