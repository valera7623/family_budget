import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/statistics/domain/category_total.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('суммирует расходы по категориям и сортирует по убыванию', () {
    final date = DateTime(2026, 11, 1);
    final totals = totalsByCategory([
      FinanceTransaction(
        id: 1,
        type: CashFlowType.expense,
        amountKopecks: 10000,
        categoryId: 1,
        date: date,
        comment: null,
      ),
      FinanceTransaction(
        id: 2,
        type: CashFlowType.expense,
        amountKopecks: 25000,
        categoryId: 2,
        date: date,
        comment: null,
      ),
      FinanceTransaction(
        id: 3,
        type: CashFlowType.expense,
        amountKopecks: 5000,
        categoryId: 1,
        date: date,
        comment: null,
      ),
      FinanceTransaction(
        id: 4,
        type: CashFlowType.income,
        amountKopecks: 90000,
        categoryId: 3,
        date: date,
        comment: null,
      ),
    ], CashFlowType.expense);

    expect(totals.map((item) => item.categoryId), [2, 1]);
    expect(totals.map((item) => item.amountKopecks), [25000, 15000]);
    expect(categorySharePercent(15000, 40000), 37);
    expect(categorySharePercent(0, 0), 0);
  });
}
