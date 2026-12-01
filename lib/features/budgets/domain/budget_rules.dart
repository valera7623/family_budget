import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/features/categories/domain/category.dart';

class InvalidBudgetException implements Exception {
  const InvalidBudgetException(this.message);

  final String message;

  @override
  String toString() => message;
}

class BudgetDraft {
  const BudgetDraft({
    required this.categoryId,
    required this.year,
    required this.month,
    required this.limitKopecks,
  });

  final int categoryId;
  final int year;
  final int month;
  final int limitKopecks;
}

void ensureValidBudget({
  required int limitKopecks,
  required Category? category,
  required int year,
  required int month,
}) {
  if (limitKopecks <= 0 || limitKopecks > maxAmountKopecks) {
    throw const InvalidBudgetException('Укажите сумму больше нуля');
  }
  if (month < 1 || month > 12 || year < 2000 || year > 2100) {
    throw const InvalidBudgetException('Некорректный месяц');
  }
  if (category == null) {
    throw const InvalidBudgetException('Категория не найдена');
  }
  if (category.kind != CashFlowType.expense) {
    throw const InvalidBudgetException('Лимит можно задать только для расходов');
  }
}
