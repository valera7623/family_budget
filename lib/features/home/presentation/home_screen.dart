import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/format/russian_dates.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/router/app_routes.dart';
import 'package:family_budget/features/budgets/domain/budget_progress.dart';
import 'package:family_budget/features/budgets/presentation/budget_providers.dart';
import 'package:family_budget/features/budgets/presentation/widgets/budget_progress_tile.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/presentation/category_providers.dart';
import 'package:family_budget/features/goals/presentation/widgets/goal_home_section.dart';
import 'package:family_budget/features/recurring/presentation/widgets/recurring_pending_section.dart';
import 'package:family_budget/features/transactions/domain/month_summary.dart';
import 'package:family_budget/features/transactions/presentation/transaction_providers.dart';
import 'package:family_budget/features/transactions/presentation/widgets/frequent_section.dart';
import 'package:family_budget/features/transactions/presentation/widgets/transaction_tile.dart';
import 'package:family_budget/shared/widgets/empty_state.dart';
import 'package:family_budget/shared/widgets/money_text.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(currentMonthProvider);
    final asyncTransactions = ref.watch(monthTransactionsProvider(month));
    final transactions = asyncTransactions.value;
    final categories = ref.watch(categoriesProvider).value ?? const <Category>[];
    final categoryById = {for (final category in categories) category.id: category};
    final warnings = [
      for (final item in ref.watch(categoryBudgetsProvider(month)).asData?.value ?? const <CategoryBudget>[])
        if (item.needsWarning) item,
    ]..sort((a, b) => _warningRank(a.status).compareTo(_warningRank(b.status)));
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Семейный бюджет')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          Text(
            formatMonthTitle(month),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 4),
          Text(
            'Текущий месяц',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          if (asyncTransactions.hasError && transactions == null)
            EmptyState(
              icon: Icons.error_outline,
              title: 'Не удалось прочитать операции',
              message: 'Данные хранятся на устройстве. Попробуйте ещё раз.',
              action: TextButton(
                onPressed: () => ref.invalidate(monthTransactionsProvider(month)),
                child: const Text('Повторить'),
              ),
            )
          else
            _SummaryCard(
              summary: transactions == null ? null : MonthSummary.fromTransactions(transactions),
            ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  key: const Key('add-expense'),
                  style: FilledButton.styleFrom(
                    backgroundColor: scheme.error,
                    foregroundColor: scheme.onError,
                  ),
                  onPressed: () => context.push(AppRoutes.newTransaction(CashFlowType.expense)),
                  icon: const Icon(Icons.remove),
                  label: const Text('Расход'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  key: const Key('add-income'),
                  onPressed: () => context.push(AppRoutes.newTransaction(CashFlowType.income)),
                  icon: const Icon(Icons.add),
                  label: const Text('Доход'),
                ),
              ),
            ],
          ),
          const FrequentSection(),
          const RecurringPendingSection(),
          if (warnings.isNotEmpty) ...[
            const SizedBox(height: 28),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Лимиты',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                TextButton(
                  key: const Key('open-limit-list'),
                  onPressed: () => context.push(AppRoutes.limits),
                  child: const Text('Все'),
                ),
              ],
            ),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  for (var index = 0; index < warnings.length; index++) ...[
                    if (index > 0) const Divider(height: 1),
                    BudgetProgressTile(
                      key: ValueKey('limit-warning-${warnings[index].category.id}'),
                      item: warnings[index],
                      onTap: () => context.push(AppRoutes.limit(warnings[index].category.id, month)),
                    ),
                  ],
                ],
              ),
            ),
          ],
          const GoalHomeSection(),
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Последние операции',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              TextButton(
                onPressed: () => context.go(AppRoutes.transactions),
                child: const Text('Все'),
              ),
            ],
          ),
          if (transactions == null)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (transactions.isEmpty)
            const EmptyState(
              key: Key('home-empty'),
              icon: Icons.receipt_long_outlined,
              title: 'Пока нет операций',
              message: 'Добавьте доход или расход — сводка месяца обновится сразу.',
            )
          else
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  for (var index = 0; index < transactions.take(5).length; index++) ...[
                    if (index > 0) const Divider(height: 1),
                    TransactionTile(
                      key: ValueKey('transaction-${transactions[index].id}'),
                      transaction: transactions[index],
                      category: categoryById[transactions[index].categoryId],
                      showDate: true,
                      onTap: () => context.push(AppRoutes.transaction(transactions[index].id)),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.summary});

  final MonthSummary? summary;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final onPrimary = scheme.onPrimary;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Остаток',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: onPrimary.withValues(alpha: 0.82),
              ),
            ),
            const SizedBox(height: 6),
            _AmountOrProgress(
              kopecks: summary?.balanceKopecks,
              signed: true,
              textKey: const Key('balance'),
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                color: onPrimary,
                fontWeight: FontWeight.w700,
              ),
              indicatorColor: onPrimary,
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: _Stat(
                    label: 'Доходы',
                    kopecks: summary?.incomeKopecks,
                    textKey: const Key('income-total'),
                    color: onPrimary,
                  ),
                ),
                Container(
                  width: 1,
                  height: 36,
                  color: onPrimary.withValues(alpha: 0.28),
                ),
                Expanded(
                  child: _Stat(
                    label: 'Расходы',
                    kopecks: summary?.expenseKopecks,
                    textKey: const Key('expense-total'),
                    color: onPrimary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.label,
    required this.kopecks,
    required this.textKey,
    required this.color,
  });

  final String label;
  final int? kopecks;
  final Key textKey;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: color.withValues(alpha: 0.82),
            ),
          ),
          const SizedBox(height: 4),
          _AmountOrProgress(
            kopecks: kopecks,
            textKey: textKey,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
            indicatorColor: color,
          ),
        ],
      ),
    );
  }
}

class _AmountOrProgress extends StatelessWidget {
  const _AmountOrProgress({
    required this.kopecks,
    required this.textKey,
    required this.style,
    required this.indicatorColor,
    this.signed = false,
  });

  final int? kopecks;
  final Key textKey;
  final TextStyle? style;
  final Color indicatorColor;
  final bool signed;

  @override
  Widget build(BuildContext context) {
    if (kopecks == null) {
      return SizedBox(
        width: 22,
        height: 22,
        child: CircularProgressIndicator(strokeWidth: 2, color: indicatorColor),
      );
    }
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: MoneyText(kopecks!, key: textKey, signed: signed, style: style),
    );
  }
}

int _warningRank(BudgetStatus? status) {
  return switch (status) {
    BudgetStatus.over => 0,
    BudgetStatus.reached => 1,
    BudgetStatus.near => 2,
    BudgetStatus.within || null => 3,
  };
}
