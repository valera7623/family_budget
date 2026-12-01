import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/recurring/domain/recurring_confirm_mode.dart';
import 'package:family_budget/features/transactions/domain/transaction_rules.dart';

class InvalidRecurringException implements Exception {
  const InvalidRecurringException(this.message);

  final String message;

  @override
  String toString() => message;
}

const recurringNameMaxLength = 80;

class RecurringDraft {
  const RecurringDraft({
    required this.name,
    required this.type,
    required this.amountKopecks,
    required this.categoryId,
    required this.dayOfMonth,
    required this.confirmMode,
    this.isActive = true,
  });

  final String name;
  final CashFlowType type;
  final int amountKopecks;
  final int categoryId;
  final int dayOfMonth;
  final RecurringConfirmMode confirmMode;
  final bool isActive;
}

String normalizeRecurringName(String raw) {
  final name = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (name.isEmpty) {
    throw const InvalidRecurringException('Введите название');
  }
  if (name.length > recurringNameMaxLength) {
    throw const InvalidRecurringException('Название длиннее $recurringNameMaxLength символов');
  }
  return name;
}

int? parseDayOfMonth(String raw) {
  final value = int.tryParse(raw.trim());
  if (value == null || value < 1 || value > 31) return null;
  return value;
}

void ensureValidRecurring({
  required int amountKopecks,
  required int dayOfMonth,
  required Category? category,
  required CashFlowType type,
}) {
  if (dayOfMonth < 1 || dayOfMonth > 31) {
    throw const InvalidRecurringException('Выберите день от 1 до 31');
  }
  if (amountKopecks <= 0 || amountKopecks > maxAmountKopecks) {
    throw const InvalidRecurringException('Укажите сумму больше нуля');
  }
  if (category == null || category.kind != type) {
    throw const InvalidRecurringException('Выберите категорию');
  }
  ensureValidTransaction(amountKopecks: amountKopecks, category: category, type: type);
}
