import 'package:isar_community/isar.dart';

import 'package:family_budget/core/date/date_keys.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/categories/data/category_mapper.dart';
import 'package:family_budget/features/categories/data/category_record.dart';
import 'package:family_budget/features/transactions/data/transaction_record.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:family_budget/features/transactions/domain/transaction_repository.dart';
import 'package:family_budget/features/transactions/domain/transaction_rules.dart';

class IsarTransactionRepository implements TransactionRepository {
  IsarTransactionRepository(this._isar);

  final Isar _isar;

  @override
  Stream<List<FinanceTransaction>> watchAll() {
    return _isar.transactionRecords.where().watch(fireImmediately: true).map((rows) {
      final items = [for (final row in rows) _toTransaction(row)]..sort(compareTransactionsDesc);
      return items;
    });
  }

  @override
  Stream<List<FinanceTransaction>> watchByMonth(DateTime month) {
    final start = monthStartKey(month);
    final end = monthEndKey(month);
    return _isar.transactionRecords
        .filter()
        .dateKeyBetween(start, end)
        .watch(fireImmediately: true)
        .map((rows) {
          final items = [for (final row in rows) _toTransaction(row)]
            ..sort(compareTransactionsDesc);
          return items;
        });
  }

  @override
  Future<FinanceTransaction?> findById(int id) async {
    final row = await _isar.transactionRecords.get(id);
    if (row == null) return null;
    return _toTransaction(row);
  }

  @override
  Future<int> add(TransactionDraft draft) {
    return _isar.writeTxn(() async {
      await _validate(draft.categoryId, draft.type, draft.amountKopecks);
      final now = DateTime.now();
      final record = TransactionRecord()
        ..type = draft.type
        ..amountKopecks = draft.amountKopecks
        ..dateKey = dateKeyOf(draft.date)
        ..categoryId = draft.categoryId
        ..comment = normalizeComment(draft.comment)
        ..receiptPhotoPath = normalizeReceiptPath(draft.receiptPhotoPath)
        ..createdAt = now
        ..updatedAt = now;
      return _isar.transactionRecords.put(record);
    });
  }

  @override
  Future<void> update(FinanceTransaction transaction) {
    return _isar.writeTxn(() async {
      final existing = await _isar.transactionRecords.get(transaction.id);
      if (existing == null) {
        throw const InvalidTransactionException('Операция не найдена');
      }
      await _validate(transaction.categoryId, transaction.type, transaction.amountKopecks);
      existing
        ..type = transaction.type
        ..amountKopecks = transaction.amountKopecks
        ..dateKey = dateKeyOf(transaction.date)
        ..categoryId = transaction.categoryId
        ..comment = normalizeComment(transaction.comment)
        ..receiptPhotoPath = normalizeReceiptPath(transaction.receiptPhotoPath)
        ..updatedAt = DateTime.now();
      await _isar.transactionRecords.put(existing);
    });
  }

  @override
  Future<void> delete(int id) {
    return _isar.writeTxn(() => _isar.transactionRecords.delete(id));
  }

  Future<void> _validate(int categoryId, CashFlowType type, int amountKopecks) async {
    final row = await _isar.categoryRecords.get(categoryId);
    final category = row == null ? null : toCategory(row);
    ensureValidTransaction(amountKopecks: amountKopecks, category: category, type: type);
  }
}

FinanceTransaction _toTransaction(TransactionRecord row) {
  return FinanceTransaction(
    id: row.id,
    type: row.type,
    amountKopecks: row.amountKopecks,
    categoryId: row.categoryId,
    date: dateFromKey(row.dateKey),
    comment: row.comment,
    receiptPhotoPath: row.receiptPhotoPath,
  );
}
