import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';

enum TransactionFilter { all, expense, income }

final currentMonthProvider = Provider<DateTime>((ref) {
  final now = DateTime.now();
  return DateTime(now.year, now.month);
});

final selectedMonthProvider = NotifierProvider<SelectedMonthController, DateTime>(
  SelectedMonthController.new,
);

class SelectedMonthController extends Notifier<DateTime> {
  @override
  DateTime build() {
    final now = DateTime.now();
    return DateTime(now.year, now.month);
  }

  void shift(int months) {
    state = DateTime(state.year, state.month + months);
  }

  void jumpToCurrent() {
    final now = DateTime.now();
    state = DateTime(now.year, now.month);
  }
}

final transactionFilterProvider = NotifierProvider<TransactionFilterController, TransactionFilter>(
  TransactionFilterController.new,
);

class TransactionFilterController extends Notifier<TransactionFilter> {
  @override
  TransactionFilter build() => TransactionFilter.all;

  void select(TransactionFilter filter) => state = filter;
}

final allTransactionsProvider = StreamProvider<List<FinanceTransaction>>((ref) {
  return ref.watch(transactionRepositoryProvider).watchAll();
});

final monthTransactionsProvider = StreamProvider.family<List<FinanceTransaction>, DateTime>((
  ref,
  month,
) {
  return ref.watch(transactionRepositoryProvider).watchByMonth(month).map((items) {
    final sorted = [...items]..sort(compareTransactionsDesc);
    return sorted;
  });
});
