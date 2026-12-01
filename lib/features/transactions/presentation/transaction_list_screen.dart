import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/date/date_keys.dart';
import 'package:family_budget/core/format/russian_dates.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/router/app_routes.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/presentation/category_providers.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:family_budget/features/transactions/presentation/transaction_providers.dart';
import 'package:family_budget/features/transactions/presentation/widgets/month_switcher.dart';
import 'package:family_budget/features/transactions/presentation/widgets/transaction_tile.dart';
import 'package:family_budget/shared/widgets/empty_state.dart';

class TransactionListScreen extends ConsumerWidget {
  const TransactionListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(selectedMonthProvider);
    final filter = ref.watch(transactionFilterProvider);
    final asyncTransactions = ref.watch(monthTransactionsProvider(month));
    final categories = ref.watch(categoriesProvider).value ?? const <Category>[];
    final categoryById = {for (final category in categories) category.id: category};

    return Scaffold(
      appBar: AppBar(title: const Text('Операции')),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('add-transaction'),
        onPressed: () => _openAddSheet(context),
        icon: const Icon(Icons.add),
        label: const Text('Операция'),
      ),
      body: Column(
        children: [
          MonthSwitcher(
            month: month,
            onPrevious: () => ref.read(selectedMonthProvider.notifier).shift(-1),
            onNext: () => ref.read(selectedMonthProvider.notifier).shift(1),
            onCurrent: () => ref.read(selectedMonthProvider.notifier).jumpToCurrent(),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: SegmentedButton<TransactionFilter>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: TransactionFilter.all, label: Text('Все')),
                ButtonSegment(value: TransactionFilter.expense, label: Text('Расходы')),
                ButtonSegment(value: TransactionFilter.income, label: Text('Доходы')),
              ],
              selected: {filter},
              onSelectionChanged: (selection) {
                ref.read(transactionFilterProvider.notifier).select(selection.first);
              },
            ),
          ),
          Expanded(
            child: asyncTransactions.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => EmptyState(
                icon: Icons.error_outline,
                title: 'Не удалось прочитать операции',
                message: 'Попробуйте ещё раз.',
                action: TextButton(
                  onPressed: () => ref.invalidate(monthTransactionsProvider(month)),
                  child: const Text('Повторить'),
                ),
              ),
              data: (transactions) {
                final visible = _applyFilter(transactions, filter);
                if (visible.isEmpty) {
                  final filtered = filter != TransactionFilter.all && transactions.isNotEmpty;
                  return EmptyState(
                    key: const Key('list-empty'),
                    icon: Icons.receipt_long_outlined,
                    title: filtered ? 'Нет операций этого типа' : 'В этом месяце пока нет операций',
                    message: filtered
                        ? 'Смените фильтр или добавьте операцию.'
                        : 'Нажмите «Операция», чтобы записать доход или расход.',
                  );
                }
                final groups = _group(visible);
                return ListView(
                  padding: const EdgeInsets.only(bottom: 96),
                  children: [
                    for (final group in groups) ...[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                        child: Text(
                          group.title,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          children: [
                            for (var index = 0; index < group.items.length; index++) ...[
                              if (index > 0) const Divider(height: 1),
                              TransactionTile(
                                key: ValueKey('transaction-${group.items[index].id}'),
                                transaction: group.items[index],
                                category: categoryById[group.items[index].categoryId],
                                onTap: () => context.push(
                                  AppRoutes.transaction(group.items[index].id),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _openAddSheet(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                key: const Key('sheet-income'),
                leading: Icon(Icons.add, color: scheme.primary),
                title: const Text('Доход'),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  context.push(AppRoutes.newTransaction(CashFlowType.income));
                },
              ),
              ListTile(
                key: const Key('sheet-expense'),
                leading: Icon(Icons.remove, color: scheme.error),
                title: const Text('Расход'),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  context.push(AppRoutes.newTransaction(CashFlowType.expense));
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

List<FinanceTransaction> _applyFilter(List<FinanceTransaction> transactions, TransactionFilter filter) {
  return switch (filter) {
    TransactionFilter.all => transactions,
    TransactionFilter.expense => [
      for (final transaction in transactions)
        if (transaction.type == CashFlowType.expense) transaction,
    ],
    TransactionFilter.income => [
      for (final transaction in transactions)
        if (transaction.type == CashFlowType.income) transaction,
    ],
  };
}

class _DayGroup {
  const _DayGroup(this.title, this.items);

  final String title;
  final List<FinanceTransaction> items;
}

List<_DayGroup> _group(List<FinanceTransaction> transactions) {
  final now = DateTime.now();
  final groups = <_DayGroup>[];
  int? lastKey;
  for (final transaction in transactions) {
    final key = dateKeyOf(transaction.date);
    if (key != lastKey) {
      groups.add(_DayGroup(formatDayGroup(transaction.date, now), [transaction]));
      lastKey = key;
    } else {
      groups.last.items.add(transaction);
    }
  }
  return groups;
}
