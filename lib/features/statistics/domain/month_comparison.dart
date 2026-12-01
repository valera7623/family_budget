import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/features/transactions/domain/month_summary.dart';

class MonthComparison {
  const MonthComparison({required this.current, required this.previous});

  final MonthSummary current;
  final MonthSummary previous;

  int get incomeDifferenceKopecks => current.incomeKopecks - previous.incomeKopecks;

  int get expenseDifferenceKopecks => current.expenseKopecks - previous.expenseKopecks;

  int get balanceDifferenceKopecks => current.balanceKopecks - previous.balanceKopecks;
}

String monthDeltaLabel(int differenceKopecks) {
  if (differenceKopecks == 0) return 'Как в прошлом месяце';
  final amount = formatKopecks(differenceKopecks.abs());
  if (differenceKopecks > 0) return 'На $amount больше';
  return 'На $amount меньше';
}
