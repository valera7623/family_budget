import 'package:isar_community/isar.dart';

import 'package:family_budget/features/settings/data/app_setting_record.dart';
import 'package:family_budget/features/settings/domain/app_theme_preference.dart';
import 'package:family_budget/features/settings/domain/settings_repository.dart';

class IsarSettingsRepository implements SettingsRepository {
  IsarSettingsRepository(this._isar);

  final Isar _isar;

  @override
  Stream<AppThemePreference> watchTheme() {
    return _watch().map((row) => row?.themePreference ?? AppThemePreference.system);
  }

  @override
  Stream<bool> watchReminders() {
    return _watch().map((row) => row?.remindersEnabled ?? true);
  }

  @override
  Future<void> setTheme(AppThemePreference preference) {
    return _save(theme: preference);
  }

  @override
  Future<void> setReminders(bool enabled) {
    return _save(reminders: enabled);
  }

  Stream<AppSettingRecord?> _watch() {
    return _isar.appSettingRecords.watchObject(1, fireImmediately: true);
  }

  Future<void> _save({AppThemePreference? theme, bool? reminders}) {
    return _isar.writeTxn(() async {
      final existing = await _isar.appSettingRecords.get(1);
      await _isar.appSettingRecords.put(
        AppSettingRecord()
          ..id = 1
          ..themePreference = theme ?? existing?.themePreference ?? AppThemePreference.system
          ..remindersEnabled = reminders ?? existing?.remindersEnabled ?? true,
      );
    });
  }
}
