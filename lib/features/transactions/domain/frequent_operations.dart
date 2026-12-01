import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';

class FrequentOperation {
  const FrequentOperation({
    required this.type,
    required this.categoryId,
    required this.comment,
    required this.uses,
  });

  final CashFlowType type;
  final int categoryId;
  final String? comment;
  final int uses;
}

const frequentOperationLimit = 6;

/// Самые повторяемые сочетания типа, категории и комментария. При равенстве — более поздние.
List<FrequentOperation> frequentOperations(List<FinanceTransaction> items, {int limit = frequentOperationLimit}) {
  final groups = <String, _Group>{};
  for (final item in items) {
    final key = '${item.type.name}|${item.categoryId}|${item.comment ?? ''}';
    final group = groups[key];
    if (group == null) {
      groups[key] = _Group(item);
      continue;
    }
    group.uses++;
    final newer =
        item.date.isAfter(group.lastDate) || (item.date == group.lastDate && item.id > group.lastId);
    if (newer) {
      group.lastDate = item.date;
      group.lastId = item.id;
    }
  }
  final sorted = groups.values.toList()
    ..sort((a, b) {
      final byUses = b.uses.compareTo(a.uses);
      if (byUses != 0) return byUses;
      final byDate = b.lastDate.compareTo(a.lastDate);
      if (byDate != 0) return byDate;
      return b.lastId.compareTo(a.lastId);
    });
  return [
    for (final group in sorted.take(limit))
      FrequentOperation(
        type: group.type,
        categoryId: group.categoryId,
        comment: group.comment,
        uses: group.uses,
      ),
  ];
}

class _Group {
  _Group(FinanceTransaction item)
    : type = item.type,
      categoryId = item.categoryId,
      comment = item.comment,
      uses = 1,
      lastDate = item.date,
      lastId = item.id;

  final CashFlowType type;
  final int categoryId;
  final String? comment;
  int uses;
  DateTime lastDate;
  int lastId;
}
