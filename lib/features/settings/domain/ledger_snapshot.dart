import 'package:family_budget/features/budgets/domain/budget_limit.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/goals/domain/goal_contribution.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';
import 'package:family_budget/features/settings/domain/app_theme_preference.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';

class LedgerSnapshot {
  const LedgerSnapshot({
    required this.theme,
    required this.remindersEnabled,
    required this.categories,
    required this.transactions,
    required this.budgets,
    required this.recurring,
    required this.goals,
    required this.contributions,
  });

  final AppThemePreference theme;
  final bool remindersEnabled;
  final List<Category> categories;
  final List<FinanceTransaction> transactions;
  final List<BudgetLimit> budgets;
  final List<RecurringRule> recurring;
  final List<SavingsGoal> goals;
  final List<GoalContribution> contributions;
}

abstract class LedgerRepository {
  Future<LedgerSnapshot> load();

  Future<void> replace(LedgerSnapshot snapshot);
}
