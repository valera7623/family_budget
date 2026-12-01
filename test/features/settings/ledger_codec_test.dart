import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/goals/domain/goal_contribution.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';
import 'package:family_budget/features/settings/domain/app_theme_preference.dart';
import 'package:family_budget/features/settings/domain/ledger_codec.dart';
import 'package:family_budget/features/settings/domain/ledger_snapshot.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('JSON сохраняет данные и заново считает накопления', () {
    final createdAt = DateTime(2026, 11, 1, 12);
    final snapshot = LedgerSnapshot(
      theme: AppThemePreference.dark,
      remindersEnabled: true,
      categories: [_products(), _salary()],
      transactions: [
        FinanceTransaction(
          id: 4,
          type: CashFlowType.expense,
          amountKopecks: 150000,
          categoryId: 1,
          date: DateTime(2026, 11, 30),
          comment: 'хлеб',
        ),
      ],
      budgets: const [],
      recurring: const [],
      goals: [
        SavingsGoal(
          id: 2,
          name: 'Отпуск',
          targetKopecks: 1000000,
          savedKopecks: 0,
          deadline: null,
          createdAt: createdAt,
        ),
      ],
      contributions: [
        GoalContribution(
          id: 3,
          goalId: 2,
          amountKopecks: 250000,
          date: DateTime(2026, 11, 2),
          comment: null,
        ),
      ],
    );

    final restored = decodeLedger(encodeLedger(snapshot));
    expect(restored.theme, AppThemePreference.dark);
    expect(restored.transactions.single.amountKopecks, 150000);
    expect(restored.transactions.single.comment, 'хлеб');
    expect(restored.goals.single.savedKopecks, 250000);
    expect(encodeLedger(restored), encodeLedger(snapshot.copyWithSaved(250000)));
  });

  test('повреждённый JSON не принимается', () {
    expect(() => decodeLedger('{'), throwsA(isA<InvalidBackupException>()));
    expect(
      () => decodeLedger('{"format":"other","version":1}'),
      throwsA(isA<InvalidBackupException>()),
    );
    final broken = encodeLedger(
      LedgerSnapshot(
        theme: AppThemePreference.system,
        remindersEnabled: true,
        categories: [_salary()],
        transactions: [
          FinanceTransaction(
            id: 1,
            type: CashFlowType.expense,
            amountKopecks: 100,
            categoryId: 3,
            date: DateTime(2026, 11, 1),
            comment: null,
          ),
        ],
        budgets: const [],
        recurring: const [],
        goals: const [],
        contributions: const [],
      ),
    );
    expect(() => decodeLedger(broken), throwsA(isA<InvalidBackupException>()));
  });
}

Category _products() {
  return const Category(
    id: 1,
    name: 'Продукты',
    kind: CashFlowType.expense,
    colorValue: 0xFF2E7D32,
    iconKey: 'shopping_basket',
    isDefault: true,
    sortOrder: 0,
  );
}

Category _salary() {
  return const Category(
    id: 3,
    name: 'Зарплата',
    kind: CashFlowType.income,
    colorValue: 0xFF1B5E20,
    iconKey: 'salary',
    isDefault: true,
    sortOrder: 1,
  );
}

extension on LedgerSnapshot {
  LedgerSnapshot copyWithSaved(int savedKopecks) {
    return LedgerSnapshot(
      theme: theme,
      remindersEnabled: remindersEnabled,
      categories: categories,
      transactions: transactions,
      budgets: budgets,
      recurring: recurring,
      goals: [
        for (final goal in goals)
          SavingsGoal(
            id: goal.id,
            name: goal.name,
            targetKopecks: goal.targetKopecks,
            savedKopecks: savedKopecks,
            deadline: goal.deadline,
            createdAt: goal.createdAt,
          ),
      ],
      contributions: contributions,
    );
  }
}
