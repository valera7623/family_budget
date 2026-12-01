import 'package:isar_community/isar.dart';

import 'package:family_budget/core/date/date_keys.dart';
import 'package:family_budget/features/budgets/data/budget_limit_record.dart';
import 'package:family_budget/features/budgets/data/budget_mapper.dart';
import 'package:family_budget/features/categories/data/category_mapper.dart';
import 'package:family_budget/features/categories/data/category_record.dart';
import 'package:family_budget/features/goals/data/goal_contribution_record.dart';
import 'package:family_budget/features/goals/data/goal_mapper.dart';
import 'package:family_budget/features/goals/data/goal_record.dart';
import 'package:family_budget/features/recurring/data/recurring_mapper.dart';
import 'package:family_budget/features/recurring/data/recurring_rule_record.dart';
import 'package:family_budget/features/settings/data/app_setting_record.dart';
import 'package:family_budget/features/settings/domain/app_theme_preference.dart';
import 'package:family_budget/features/settings/domain/ledger_snapshot.dart';
import 'package:family_budget/features/transactions/data/transaction_record.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';

class IsarLedgerRepository implements LedgerRepository {
  IsarLedgerRepository(this._isar);

  final Isar _isar;

  @override
  Future<LedgerSnapshot> load() async {
    final categories = await _isar.categoryRecords.where().findAll();
    final transactions = await _isar.transactionRecords.where().findAll();
    final budgets = await _isar.budgetLimitRecords.where().findAll();
    final recurring = await _isar.recurringRuleRecords.where().findAll();
    final goals = await _isar.goalRecords.where().findAll();
    final contributions = await _isar.goalContributionRecords.where().findAll();
    final settings = await _isar.appSettingRecords.get(1);
    return LedgerSnapshot(
      theme: settings?.themePreference ?? AppThemePreference.system,
      remindersEnabled: settings?.remindersEnabled ?? true,
      categories: [for (final row in categories) toCategory(row)],
      transactions: [for (final row in transactions) _transaction(row)],
      budgets: [for (final row in budgets) toBudgetLimit(row)],
      recurring: [for (final row in recurring) toRecurringRule(row)],
      goals: [for (final row in goals) toSavingsGoal(row)],
      contributions: [for (final row in contributions) toGoalContribution(row)],
    );
  }

  @override
  Future<void> replace(LedgerSnapshot snapshot) {
    final now = DateTime.now();
    return _isar.writeTxn(() async {
      await _isar.transactionRecords.clear();
      await _isar.budgetLimitRecords.clear();
      await _isar.recurringRuleRecords.clear();
      await _isar.goalContributionRecords.clear();
      await _isar.goalRecords.clear();
      await _isar.categoryRecords.clear();
      await _isar.appSettingRecords.clear();
      if (snapshot.categories.isNotEmpty) {
        await _isar.categoryRecords.putAll([
          for (final item in snapshot.categories)
            CategoryRecord()
              ..id = item.id
              ..name = item.name
              ..kind = item.kind
              ..colorValue = item.colorValue
              ..iconKey = item.iconKey
              ..isDefault = item.isDefault
              ..sortOrder = item.sortOrder,
        ]);
      }
      if (snapshot.transactions.isNotEmpty) {
        await _isar.transactionRecords.putAll([
          for (final item in snapshot.transactions)
            TransactionRecord()
              ..id = item.id
              ..type = item.type
              ..amountKopecks = item.amountKopecks
              ..dateKey = dateKeyOf(item.date)
              ..categoryId = item.categoryId
              ..comment = item.comment
              ..receiptPhotoPath = item.receiptPhotoPath
              ..createdAt = item.date
              ..updatedAt = now,
        ]);
      }
      if (snapshot.budgets.isNotEmpty) {
        await _isar.budgetLimitRecords.putAll([
          for (final item in snapshot.budgets)
            BudgetLimitRecord()
              ..id = item.id
              ..categoryId = item.categoryId
              ..year = item.year
              ..month = item.month
              ..limitKopecks = item.limitKopecks,
        ]);
      }
      if (snapshot.recurring.isNotEmpty) {
        await _isar.recurringRuleRecords.putAll([
          for (final item in snapshot.recurring)
            RecurringRuleRecord()
              ..id = item.id
              ..type = item.type
              ..amountKopecks = item.amountKopecks
              ..categoryId = item.categoryId
              ..comment = item.comment
              ..dayOfMonth = item.dayOfMonth
              ..confirmMode = item.confirmMode
              ..isActive = item.isActive
              ..lastAppliedYear = item.lastAppliedYear
              ..lastAppliedMonth = item.lastAppliedMonth
              ..createdAt = now,
        ]);
      }
      if (snapshot.goals.isNotEmpty) {
        await _isar.goalRecords.putAll([
          for (final item in snapshot.goals)
            GoalRecord()
              ..id = item.id
              ..name = item.name
              ..targetKopecks = item.targetKopecks
              ..savedKopecks = item.savedKopecks
              ..deadline = item.deadline
              ..createdAt = item.createdAt,
        ]);
      }
      if (snapshot.contributions.isNotEmpty) {
        await _isar.goalContributionRecords.putAll([
          for (final item in snapshot.contributions)
            GoalContributionRecord()
              ..id = item.id
              ..goalId = item.goalId
              ..amountKopecks = item.amountKopecks
              ..dateKey = dateKeyOf(item.date)
              ..comment = item.comment
              ..createdAt = now,
        ]);
      }
      await _isar.appSettingRecords.put(
        AppSettingRecord()
          ..id = 1
          ..themePreference = snapshot.theme
          ..remindersEnabled = snapshot.remindersEnabled,
      );
    });
  }
}

FinanceTransaction _transaction(TransactionRecord row) {
  return FinanceTransaction(
    id: row.id,
    type: row.type,
    amountKopecks: row.amountKopecks,
    categoryId: row.categoryId,
    date: dateFromKey(row.dateKey),
    comment: row.comment,
    receiptPhotoPath: row.receiptPhotoPath,
  );
}
