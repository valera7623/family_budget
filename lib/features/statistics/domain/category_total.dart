import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';

class CategoryTotal {
  const CategoryTotal({required this.categoryId, required this.amountKopecks});

  final int categoryId;
  final int amountKopecks;
}

List<CategoryTotal> totalsByCategory(
  List<FinanceTransaction> transactions,
  CashFlowType type,
) {
  final sums = <int, int>{};
  for (final transaction in transactions) {
    if (transaction.type != type) continue;
    sums.update(
      transaction.categoryId,
      (value) => value + transaction.amountKopecks,
      ifAbsent: () => transaction.amountKopecks,
    );
  }
  final totals = [
    for (final entry in sums.entries)
      CategoryTotal(categoryId: entry.key, amountKopecks: entry.value),
  ]..sort((a, b) => b.amountKopecks.compareTo(a.amountKopecks));
  return totals;
}

int categorySharePercent(int amountKopecks, int totalKopecks) {
  if (totalKopecks <= 0) return 0;
  return (amountKopecks * 100) ~/ totalKopecks;
}
