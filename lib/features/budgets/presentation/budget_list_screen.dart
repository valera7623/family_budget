import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/router/app_routes.dart';
import 'package:family_budget/features/budgets/presentation/budget_providers.dart';
import 'package:family_budget/features/budgets/presentation/widgets/budget_progress_tile.dart';
import 'package:family_budget/features/transactions/presentation/transaction_providers.dart';
import 'package:family_budget/features/transactions/presentation/widgets/month_switcher.dart';
import 'package:family_budget/shared/widgets/empty_state.dart';

class BudgetListScreen extends ConsumerStatefulWidget {
  const BudgetListScreen({super.key});

  @override
  ConsumerState<BudgetListScreen> createState() => _BudgetListScreenState();
}

class _BudgetListScreenState extends ConsumerState<BudgetListScreen> {
  late DateTime _month;

  @override
  void initState() {
    super.initState();
    _month = ref.read(currentMonthProvider);
  }

  @override
  Widget build(BuildContext context) {
    final budgets = ref.watch(categoryBudgetsProvider(_month));
    return Scaffold(
      appBar: AppBar(title: const Text('Лимиты')),
      body: Column(
        children: [
          MonthSwitcher(
            month: _month,
            onPrevious: () => setState(() => _month = DateTime(_month.year, _month.month - 1)),
            onNext: () => setState(() => _month = DateTime(_month.year, _month.month + 1)),
            onCurrent: () => setState(() => _month = ref.read(currentMonthProvider)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Text(
              'Лимит действует только в выбранном месяце. Предупреждение появляется с 80%.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: budgets.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => EmptyState(
                icon: Icons.error_outline,
                title: 'Не удалось прочитать лимиты',
                message: 'Попробуйте ещё раз.',
                action: TextButton(
                  onPressed: () => ref.invalidate(categoryBudgetsProvider(_month)),
                  child: const Text('Повторить'),
                ),
              ),
              data: (items) {
                if (items.isEmpty) {
                  return const EmptyState(
                    icon: Icons.flag_outlined,
                    title: 'Нет категорий расходов',
                    message: 'Сначала добавьте категорию расхода.',
                  );
                }
                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  children: [
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          for (var index = 0; index < items.length; index++) ...[
                            if (index > 0) const Divider(height: 1),
                            BudgetProgressTile(
                              key: ValueKey('limit-row-${items[index].category.id}'),
                              item: items[index],
                              statusKey: Key('limit-status-${items[index].category.id}'),
                              onTap: () => context.push(
                                AppRoutes.limit(items[index].category.id, _month),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
