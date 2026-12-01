import 'package:family_budget/features/settings/domain/app_theme_preference.dart';

abstract class SettingsRepository {
  Stream<AppThemePreference> watchTheme();

  Future<void> setTheme(AppThemePreference preference);

  Stream<bool> watchReminders();

  Future<void> setReminders(bool enabled);
}
