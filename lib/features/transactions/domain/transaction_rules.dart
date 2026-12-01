import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/categories/domain/category.dart';

class InvalidTransactionException implements Exception {
  const InvalidTransactionException(this.message);

  final String message;

  @override
  String toString() => message;
}

const commentMaxLength = 200;

final _receiptPath = RegExp(r'^photos/[^/]+\.(jpg|jpeg|png|webp|heic)$');

String? normalizeReceiptPath(String? raw) {
  if (raw == null || raw.isEmpty) return null;
  if (!_receiptPath.hasMatch(raw)) {
    throw const InvalidTransactionException('Некорректный путь к фото');
  }
  return raw;
}

String? normalizeComment(String? comment) {
  final trimmed = comment?.trim();
  if (trimmed == null || trimmed.isEmpty) return null;
  if (trimmed.length > commentMaxLength) {
    throw const InvalidTransactionException('Комментарий длиннее 200 символов');
  }
  return trimmed;
}

void ensureValidTransaction({
  required int amountKopecks,
  required Category? category,
  required CashFlowType type,
}) {
  if (amountKopecks <= 0) {
    throw const InvalidTransactionException('Сумма должна быть больше нуля');
  }
  if (category == null || category.kind != type) {
    throw const InvalidTransactionException('Выберите категорию');
  }
}
