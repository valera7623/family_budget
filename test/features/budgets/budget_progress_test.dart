import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/budgets/domain/budget_limit.dart';
import 'package:family_budget/features/budgets/domain/budget_progress.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final products = _category(id: 1, name: 'Продукты', order: 1);
  final transport = _category(id: 2, name: 'Транспорт', order: 0);

  test('80% — близко к лимиту, 100% — исчерпан, выше — превышен', () {
    expect(budgetStatus(spentKopecks: 79900, limitKopecks: 100000), BudgetStatus.within);
    expect(budgetStatus(spentKopecks: 80000, limitKopecks: 100000), BudgetStatus.near);
    expect(budgetStatus(spentKopecks: 99999, limitKopecks: 100000), BudgetStatus.near);
    expect(budgetStatus(spentKopecks: 100000, limitKopecks: 100000), BudgetStatus.reached);
    expect(budgetStatus(spentKopecks: 100001, limitKopecks: 100000), BudgetStatus.over);
    expect(budgetPercent(spentKopecks: 90000, limitKopecks: 100000), 90);
    expect(
      budgetStatusText(spentKopecks: 90000, limitKopecks: 100000),
      'Близко к лимиту · осталось 100,00\u00A0₽',
    );
    expect(
      budgetStatusText(spentKopecks: 140000, limitKopecks: 100000),
      'Превышен на 400,00\u00A0₽',
    );
  });

  test('прогресс считает только расходы выбранных категорий', () {
    final items = buildCategoryBudgets(
      categories: [
        products,
        transport,
        _category(id: 3, name: 'Зарплата', order: 2, kind: CashFlowType.income),
      ],
      limits: const [
        BudgetLimit(id: 1, categoryId: 1, year: 2026, month: 11, limitKopecks: 100000),
        BudgetLimit(id: 2, categoryId: 9, year: 2026, month: 11, limitKopecks: 50000),
      ],
      transactions: [
        _transaction(id: 1, categoryId: 1, amount: 40000),
        _transaction(id: 2, categoryId: 1, amount: 50000),
        _transaction(id: 3, categoryId: 3, amount: 1000000, type: CashFlowType.income),
      ],
    );

    expect(items.map((item) => item.category.name), ['Транспорт', 'Продукты']);
    expect(items[1].spentKopecks, 90000);
    expect(items[1].status, BudgetStatus.near);
    expect(items[1].needsWarning, isTrue);
    expect(items.first.limit, isNull);
    expect(items.first.needsWarning, isFalse);
  });
}

Category _category({
  required int id,
  required String name,
  required int order,
  CashFlowType kind = CashFlowType.expense,
}) {
  return Category(
    id: id,
    name: name,
    kind: kind,
    colorValue: 0xFF2E7D32,
    iconKey: 'other',
    isDefault: true,
    sortOrder: order,
  );
}

FinanceTransaction _transaction({
  required int id,
  required int categoryId,
  required int amount,
  CashFlowType type = CashFlowType.expense,
}) {
  return FinanceTransaction(
    id: id,
    type: type,
    amountKopecks: amount,
    categoryId: categoryId,
    date: DateTime(2026, 11, 30),
    comment: null,
  );
}
