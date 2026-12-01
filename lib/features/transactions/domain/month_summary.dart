import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';

class MonthSummary {
  const MonthSummary({required this.incomeKopecks, required this.expenseKopecks});

  static const empty = MonthSummary(incomeKopecks: 0, expenseKopecks: 0);

  final int incomeKopecks;
  final int expenseKopecks;

  int get balanceKopecks => incomeKopecks - expenseKopecks;

  factory MonthSummary.fromTransactions(List<FinanceTransaction> transactions) {
    var income = 0;
    var expense = 0;
    for (final transaction in transactions) {
      switch (transaction.type) {
        case CashFlowType.income:
          income += transaction.amountKopecks;
        case CashFlowType.expense:
          expense += transaction.amountKopecks;
      }
    }
    return MonthSummary(incomeKopecks: income, expenseKopecks: expense);
  }
}
