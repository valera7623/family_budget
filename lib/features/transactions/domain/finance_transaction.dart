import 'package:family_budget/core/date/date_keys.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';

class FinanceTransaction {
  const FinanceTransaction({
    required this.id,
    required this.type,
    required this.amountKopecks,
    required this.categoryId,
    required this.date,
    required this.comment,
    this.receiptPhotoPath,
  });

  final int id;
  final CashFlowType type;
  final int amountKopecks;
  final int categoryId;
  final DateTime date;
  final String? comment;
  final String? receiptPhotoPath;

  FinanceTransaction copyWith({
    CashFlowType? type,
    int? amountKopecks,
    int? categoryId,
    DateTime? date,
    String? comment,
    String? receiptPhotoPath,
  }) {
    return FinanceTransaction(
      id: id,
      type: type ?? this.type,
      amountKopecks: amountKopecks ?? this.amountKopecks,
      categoryId: categoryId ?? this.categoryId,
      date: date ?? this.date,
      comment: comment ?? this.comment,
      receiptPhotoPath: receiptPhotoPath ?? this.receiptPhotoPath,
    );
  }
}

class TransactionDraft {
  const TransactionDraft({
    required this.type,
    required this.amountKopecks,
    required this.categoryId,
    required this.date,
    this.comment,
    this.receiptPhotoPath,
  });

  final CashFlowType type;
  final int amountKopecks;
  final int categoryId;
  final DateTime date;
  final String? comment;
  final String? receiptPhotoPath;
}

int compareTransactionsDesc(FinanceTransaction a, FinanceTransaction b) {
  final byDate = dateKeyOf(b.date).compareTo(dateKeyOf(a.date));
  if (byDate != 0) return byDate;
  return b.id.compareTo(a.id);
}
