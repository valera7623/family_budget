import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/router/app_routes.dart';
import 'package:family_budget/features/recurring/domain/recurring_schedule.dart';
import 'package:family_budget/features/recurring/presentation/recurring_providers.dart';
import 'package:family_budget/features/recurring/presentation/widgets/recurring_rule_tile.dart';
import 'package:family_budget/shared/widgets/empty_state.dart';

class RecurringListScreen extends ConsumerWidget {
  const RecurringListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rules = ref.watch(recurringRulesProvider);
    final today = DateTime.now();

    return Scaffold(
      appBar: AppBar(title: const Text('Повторяющиеся')),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('add-recurring'),
        onPressed: () => context.push(AppRoutes.newRecurring),
        icon: const Icon(Icons.add),
        label: const Text('Правило'),
      ),
      body: rules.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => EmptyState(
          icon: Icons.error_outline,
          title: 'Не удалось прочитать правила',
          message: 'Попробуйте ещё раз.',
          action: TextButton(
            onPressed: () => ref.invalidate(recurringRulesProvider),
            child: const Text('Повторить'),
          ),
        ),
        data: (items) {
          if (items.isEmpty) {
            return const EmptyState(
              key: Key('recurring-empty'),
              icon: Icons.event_repeat,
              title: 'Пока нет повторяющихся операций',
              message: 'Добавьте зарплату, ЖКХ, кружок или подписку.',
            );
          }
          final pendingIds = {for (final rule in pendingRecurring(items, today)) rule.id};
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            children: [
              Text(
                'Автоматические вносятся в день платежа. Ручные ждут подтверждения. Напоминание приходит в 9:00.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    for (var index = 0; index < items.length; index++) ...[
                      if (index > 0) const Divider(height: 1),
                      RecurringRuleTile(
                        key: ValueKey('recurring-row-${items[index].id}'),
                        rule: items[index],
                        pending: pendingIds.contains(items[index].id),
                        onOpen: () => context.push(AppRoutes.recurringRule(items[index].id)),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
