import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:family_budget/features/transactions/domain/month_summary.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('остаток равен доходам минус расходы', () {
    final date = DateTime(2026, 11, 30);
    final summary = MonthSummary.fromTransactions([
      FinanceTransaction(
        id: 1,
        type: CashFlowType.income,
        amountKopecks: 1000000,
        categoryId: 3,
        date: date,
        comment: null,
      ),
      FinanceTransaction(
        id: 2,
        type: CashFlowType.expense,
        amountKopecks: 150000,
        categoryId: 1,
        date: date,
        comment: 'хлеб',
      ),
    ]);

    expect(summary.incomeKopecks, 1000000);
    expect(summary.expenseKopecks, 150000);
    expect(summary.balanceKopecks, 850000);
  });
}
