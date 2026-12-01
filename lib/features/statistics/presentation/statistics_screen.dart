import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/presentation/category_providers.dart';
import 'package:family_budget/features/statistics/domain/category_total.dart';
import 'package:family_budget/features/statistics/domain/month_comparison.dart';
import 'package:family_budget/features/statistics/presentation/category_breakdown.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:family_budget/features/transactions/domain/month_summary.dart';
import 'package:family_budget/features/transactions/presentation/transaction_providers.dart';
import 'package:family_budget/features/transactions/presentation/widgets/month_switcher.dart';
import 'package:family_budget/shared/widgets/empty_state.dart';
import 'package:family_budget/shared/widgets/money_text.dart';

class StatisticsScreen extends ConsumerStatefulWidget {
  const StatisticsScreen({super.key});

  @override
  ConsumerState<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends ConsumerState<StatisticsScreen> {
  late DateTime _month;
  CashFlowType _chartType = CashFlowType.expense;

  @override
  void initState() {
    super.initState();
    _month = ref.read(currentMonthProvider);
  }

  @override
  Widget build(BuildContext context) {
    final previous = DateTime(_month.year, _month.month - 1);
    final currentTransactions = ref.watch(monthTransactionsProvider(_month));
    final previousTransactions = ref.watch(monthTransactionsProvider(previous));
    final categories = ref.watch(categoriesProvider).value ?? const <Category>[];

    return Scaffold(
      appBar: AppBar(title: const Text('Статистика')),
      body: Column(
        children: [
          MonthSwitcher(
            month: _month,
            onPrevious: () => setState(() => _month = DateTime(_month.year, _month.month - 1)),
            onNext: () => setState(() => _month = DateTime(_month.year, _month.month + 1)),
            onCurrent: () => setState(() => _month = ref.read(currentMonthProvider)),
          ),
          Expanded(
            child: _buildBody(
              context,
              current: currentTransactions,
              previous: previousTransactions,
              categories: categories,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context, {
    required AsyncValue<List<FinanceTransaction>> current,
    required AsyncValue<List<FinanceTransaction>> previous,
    required List<Category> categories,
  }) {
    if (current.hasError && current.value == null) return _error();
    if (previous.hasError && previous.value == null) return _error();
    final currentItems = current.value;
    final previousItems = previous.value;
    if (currentItems == null || previousItems == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final report = MonthComparison(
      current: MonthSummary.fromTransactions(currentItems),
      previous: MonthSummary.fromTransactions(previousItems),
    );
    final totals = totalsByCategory(currentItems, _chartType);
    final total = totals.fold<int>(0, (sum, item) => sum + item.amountKopecks);
    final byId = {for (final category in categories) category.id: category};
    final fallback = Theme.of(context).colorScheme.outline;
    final slices = [
      for (final item in totals)
        categorySlice(
          categoryId: item.categoryId,
          amountKopecks: item.amountKopecks,
          totalKopecks: total,
          category: byId[item.categoryId],
          fallbackColor: fallback,
        ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
      children: [
        _TotalsCard(report: report),
        const SizedBox(height: 12),
        _ComparisonCard(report: report),
        const SizedBox(height: 20),
        SegmentedButton<CashFlowType>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(
              value: CashFlowType.expense,
              label: Text('Расходы', key: Key('stat-expenses')),
            ),
            ButtonSegment(
              value: CashFlowType.income,
              label: Text('Доходы', key: Key('stat-incomes')),
            ),
          ],
          selected: {_chartType},
          onSelectionChanged: (selection) => setState(() => _chartType = selection.first),
        ),
        const SizedBox(height: 12),
        CategoryBreakdown(
          slices: slices,
          emptyMessage: _chartType == CashFlowType.expense
              ? 'В этом месяце нет расходов'
              : 'В этом месяце нет доходов',
        ),
      ],
    );
  }

  Widget _error() {
    return EmptyState(
      icon: Icons.error_outline,
      title: 'Не удалось посчитать статистику',
      message: 'Попробуйте ещё раз.',
      action: TextButton(
        onPressed: () {
          ref.invalidate(monthTransactionsProvider(_month));
          ref.invalidate(monthTransactionsProvider(DateTime(_month.year, _month.month - 1)));
        },
        child: const Text('Повторить'),
      ),
    );
  }
}

class _TotalsCard extends StatelessWidget {
  const _TotalsCard({required this.report});

  final MonthComparison report;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            _AmountRow(
              label: 'Доходы',
              kopecks: report.current.incomeKopecks,
              textKey: const Key('stat-income'),
            ),
            _AmountRow(
              label: 'Расходы',
              kopecks: report.current.expenseKopecks,
              textKey: const Key('stat-expense'),
            ),
            _AmountRow(
              label: 'Остаток',
              kopecks: report.current.balanceKopecks,
              textKey: const Key('stat-balance'),
              signed: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.label,
    required this.kopecks,
    required this.textKey,
    this.signed = false,
  });

  final String label;
  final int kopecks;
  final Key textKey;
  final bool signed;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      title: Text(label),
      trailing: MoneyText(
        kopecks,
        key: textKey,
        signed: signed,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _ComparisonCard extends StatelessWidget {
  const _ComparisonCard({required this.report});

  final MonthComparison report;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Сравнение с прошлым месяцем', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            _DeltaRow(
              label: 'Доходы',
              difference: report.incomeDifferenceKopecks,
              textKey: const Key('stat-income-delta'),
              positiveColor: scheme.primary,
              negativeColor: scheme.error,
            ),
            _DeltaRow(
              label: 'Расходы',
              difference: report.expenseDifferenceKopecks,
              textKey: const Key('stat-expense-delta'),
              positiveColor: scheme.error,
              negativeColor: scheme.primary,
            ),
            _DeltaRow(
              label: 'Остаток',
              difference: report.balanceDifferenceKopecks,
              textKey: const Key('stat-balance-delta'),
              positiveColor: scheme.primary,
              negativeColor: scheme.error,
            ),
          ],
        ),
      ),
    );
  }
}

class _DeltaRow extends StatelessWidget {
  const _DeltaRow({
    required this.label,
    required this.difference,
    required this.textKey,
    required this.positiveColor,
    required this.negativeColor,
  });

  final String label;
  final int difference;
  final Key textKey;
  final Color positiveColor;
  final Color negativeColor;

  @override
  Widget build(BuildContext context) {
    final color = difference == 0
        ? Theme.of(context).colorScheme.onSurfaceVariant
        : (difference > 0 ? positiveColor : negativeColor);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Flexible(
            child: Text(
              monthDeltaLabel(difference),
              key: textKey,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}
