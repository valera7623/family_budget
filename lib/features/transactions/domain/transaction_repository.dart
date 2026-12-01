import 'package:family_budget/features/transactions/domain/finance_transaction.dart';

abstract class TransactionRepository {
  Stream<List<FinanceTransaction>> watchAll();

  Stream<List<FinanceTransaction>> watchByMonth(DateTime month);

  Future<FinanceTransaction?> findById(int id);

  Future<int> add(TransactionDraft draft);

  Future<void> update(FinanceTransaction transaction);

  Future<void> delete(int id);
}
