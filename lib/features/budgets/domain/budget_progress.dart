import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/features/budgets/domain/budget_limit.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';

/// Доля лимита, начиная с которой расход считается близким к пределу: 4/5, то есть 80%.
const budgetNearLimitNumerator = 4;
const budgetNearLimitDenominator = 5;

enum BudgetStatus { within, near, reached, over }

class CategoryBudget {
  const CategoryBudget({
    required this.category,
    required this.limit,
    required this.spentKopecks,
  });

  final Category category;
  final BudgetLimit? limit;
  final int spentKopecks;

  BudgetStatus? get status {
    final current = limit;
    if (current == null) return null;
    return budgetStatus(spentKopecks: spentKopecks, limitKopecks: current.limitKopecks);
  }

  bool get needsWarning {
    final current = status;
    return current == BudgetStatus.near ||
        current == BudgetStatus.reached ||
        current == BudgetStatus.over;
  }
}

BudgetStatus budgetStatus({required int spentKopecks, required int limitKopecks}) {
  if (spentKopecks > limitKopecks) return BudgetStatus.over;
  if (spentKopecks == limitKopecks) return BudgetStatus.reached;
  if (spentKopecks * budgetNearLimitDenominator >= limitKopecks * budgetNearLimitNumerator) {
    return BudgetStatus.near;
  }
  return BudgetStatus.within;
}

String budgetStatusText({required int spentKopecks, required int limitKopecks}) {
  final status = budgetStatus(spentKopecks: spentKopecks, limitKopecks: limitKopecks);
  switch (status) {
    case BudgetStatus.within:
      return 'Осталось ${formatKopecks(limitKopecks - spentKopecks)}';
    case BudgetStatus.near:
      return 'Близко к лимиту · осталось ${formatKopecks(limitKopecks - spentKopecks)}';
    case BudgetStatus.reached:
      return 'Лимит исчерпан';
    case BudgetStatus.over:
      return 'Превышен на ${formatKopecks(spentKopecks - limitKopecks)}';
  }
}

int budgetPercent({required int spentKopecks, required int limitKopecks}) {
  if (limitKopecks <= 0) return 0;
  return (spentKopecks * 100) ~/ limitKopecks;
}

double budgetProgressValue({required int spentKopecks, required int limitKopecks}) {
  if (limitKopecks <= 0 || spentKopecks <= 0) return 0;
  final value = spentKopecks / limitKopecks;
  if (value > 1) return 1;
  return value;
}

List<CategoryBudget> buildCategoryBudgets({
  required List<Category> categories,
  required List<BudgetLimit> limits,
  required List<FinanceTransaction> transactions,
}) {
  final expense = [
    for (final category in categories)
      if (category.kind == CashFlowType.expense) category,
  ]..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  final limitByCategory = {for (final limit in limits) limit.categoryId: limit};
  final spent = <int, int>{};
  for (final transaction in transactions) {
    if (transaction.type != CashFlowType.expense) continue;
    spent[transaction.categoryId] = (spent[transaction.categoryId] ?? 0) + transaction.amountKopecks;
  }
  return [
    for (final category in expense)
      CategoryBudget(
        category: category,
        limit: limitByCategory[category.id],
        spentKopecks: spent[category.id] ?? 0,
      ),
  ];
}
