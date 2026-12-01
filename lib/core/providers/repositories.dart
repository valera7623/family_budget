import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:family_budget/core/database/isar_provider.dart';
import 'package:family_budget/features/budgets/data/isar_budget_repository.dart';
import 'package:family_budget/features/budgets/domain/budget_repository.dart';
import 'package:family_budget/features/categories/data/isar_category_repository.dart';
import 'package:family_budget/features/categories/domain/category_repository.dart';
import 'package:family_budget/features/goals/data/isar_goal_repository.dart';
import 'package:family_budget/features/goals/domain/goal_repository.dart';
import 'package:family_budget/features/recurring/data/isar_recurring_repository.dart';
import 'package:family_budget/features/recurring/domain/recurring_repository.dart';
import 'package:family_budget/features/recurring/data/plugin_reminder_gateway.dart';
import 'package:family_budget/features/recurring/domain/reminder_gateway.dart';
import 'package:family_budget/features/settings/data/file_backup_store.dart';
import 'package:family_budget/features/settings/data/isar_ledger_repository.dart';
import 'package:family_budget/features/settings/data/isar_settings_repository.dart';
import 'package:family_budget/features/settings/domain/backup_store.dart';
import 'package:family_budget/features/settings/domain/ledger_snapshot.dart';
import 'package:family_budget/features/settings/domain/settings_repository.dart';
import 'package:family_budget/features/transactions/data/isar_transaction_repository.dart';
import 'package:family_budget/features/transactions/domain/transaction_repository.dart';

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return IsarCategoryRepository(ref.watch(isarProvider));
});

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  return IsarTransactionRepository(ref.watch(isarProvider));
});

final budgetRepositoryProvider = Provider<BudgetRepository>((ref) {
  return IsarBudgetRepository(ref.watch(isarProvider));
});

final recurringRepositoryProvider = Provider<RecurringRepository>((ref) {
  return IsarRecurringRepository(ref.watch(isarProvider));
});

final goalRepositoryProvider = Provider<GoalRepository>((ref) {
  return IsarGoalRepository(ref.watch(isarProvider));
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return IsarSettingsRepository(ref.watch(isarProvider));
});

final ledgerRepositoryProvider = Provider<LedgerRepository>((ref) {
  return IsarLedgerRepository(ref.watch(isarProvider));
});

final backupStoreProvider = Provider<BackupStore>((ref) {
  return FileBackupStore();
});

final reminderGatewayProvider = Provider<ReminderGateway>((ref) {
  return PluginReminderGateway();
});
