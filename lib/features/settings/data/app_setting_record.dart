import 'package:isar_community/isar.dart';

import 'package:family_budget/features/settings/domain/app_theme_preference.dart';

part 'app_setting_record.g.dart';

@collection
class AppSettingRecord {
  Id id = 1;

  @enumerated
  late AppThemePreference themePreference;

  bool remindersEnabled = true;
}
