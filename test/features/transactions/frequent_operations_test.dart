import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:family_budget/features/transactions/domain/frequent_operations.dart';
import 'package:family_budget/features/transactions/domain/transaction_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('частые операции сортируются по числу повторов', () {
    final items = [
      _item(1, CashFlowType.expense, 1, 'Хлеб', DateTime(2026, 11, 1)),
      _item(2, CashFlowType.expense, 1, 'Хлеб', DateTime(2026, 11, 2)),
      _item(3, CashFlowType.expense, 1, 'Хлеб', DateTime(2026, 11, 3)),
      _item(4, CashFlowType.income, 3, null, DateTime(2026, 11, 10)),
      _item(5, CashFlowType.expense, 2, null, DateTime(2026, 11, 11)),
      _item(6, CashFlowType.expense, 2, null, DateTime(2026, 11, 12)),
    ];

    final frequent = frequentOperations(items);
    expect(frequent, hasLength(3));
    expect(frequent.first.comment, 'Хлеб');
    expect(frequent.first.uses, 3);
    expect(frequent[1].categoryId, 2);
    expect(frequent[1].uses, 2);
  });

  test('путь фото чека принимает только локальный файл', () {
    expect(normalizeReceiptPath(null), isNull);
    expect(normalizeReceiptPath('photos/1.jpg'), 'photos/1.jpg');
    expect(() => normalizeReceiptPath('../secret.jpg'), throwsA(isA<InvalidTransactionException>()));
  });
}

FinanceTransaction _item(int id, CashFlowType type, int categoryId, String? comment, DateTime date) {
  return FinanceTransaction(
    id: id,
    type: type,
    amountKopecks: 100,
    categoryId: categoryId,
    date: date,
    comment: comment,
  );
}
