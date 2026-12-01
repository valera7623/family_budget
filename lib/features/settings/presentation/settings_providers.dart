import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/settings/domain/app_theme_preference.dart';
import 'package:family_budget/features/settings/domain/backup_store.dart';

final themePreferenceProvider = StreamProvider<AppThemePreference>((ref) {
  return ref.watch(settingsRepositoryProvider).watchTheme();
});

final remindersEnabledProvider = StreamProvider<bool>((ref) {
  return ref.watch(settingsRepositoryProvider).watchReminders();
});

final backupListProvider = FutureProvider<List<BackupFile>>((ref) {
  return ref.watch(backupStoreProvider).list();
});
