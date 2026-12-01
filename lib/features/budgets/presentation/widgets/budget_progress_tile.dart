import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/features/budgets/domain/budget_progress.dart';
import 'package:family_budget/features/categories/presentation/category_style.dart';

class BudgetProgressTile extends StatelessWidget {
  const BudgetProgressTile({
    super.key,
    required this.item,
    required this.onTap,
    this.statusKey,
  });

  final CategoryBudget item;
  final VoidCallback onTap;
  final Key? statusKey;

  @override
  Widget build(BuildContext context) {
    final category = item.category;
    final limit = item.limit;
    final scheme = Theme.of(context).colorScheme;
    final over = item.status == BudgetStatus.over;
    final color = _statusColor(context, item.status) ?? colorForCategory(category);
    return Material(
      color: over ? scheme.errorContainer : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: color.withValues(alpha: 0.16),
                child: Icon(iconForCategory(category), color: color, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: over ? scheme.error : null,
                        fontWeight: over ? FontWeight.w700 : null,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (limit == null)
                      Text('Лимит не задан', key: statusKey)
                    else ...[
                      Text('${formatKopecks(item.spentKopecks)} из ${formatKopecks(limit.limitKopecks)}'),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          minHeight: 8,
                          value: budgetProgressValue(
                            spentKopecks: item.spentKopecks,
                            limitKopecks: limit.limitKopecks,
                          ),
                          color: color,
                          backgroundColor: color.withValues(alpha: 0.16),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        budgetStatusText(
                          spentKopecks: item.spentKopecks,
                          limitKopecks: limit.limitKopecks,
                        ),
                        key: statusKey,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: color,
                          fontWeight: over ? FontWeight.w700 : null,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Color? _statusColor(BuildContext context, BudgetStatus? status) {
  return switch (status) {
    BudgetStatus.near || BudgetStatus.reached => const Color(0xFFEF6C00),
    BudgetStatus.over => Theme.of(context).colorScheme.error,
    BudgetStatus.within || null => null,
  };
}
