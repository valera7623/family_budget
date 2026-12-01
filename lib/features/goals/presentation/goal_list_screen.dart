import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/router/app_routes.dart';
import 'package:family_budget/features/goals/presentation/goal_providers.dart';
import 'package:family_budget/features/goals/presentation/widgets/goal_progress_tile.dart';
import 'package:family_budget/shared/widgets/empty_state.dart';

class GoalListScreen extends ConsumerWidget {
  const GoalListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(goalsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Цели')),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('add-goal'),
        onPressed: () => context.push(AppRoutes.newGoal),
        icon: const Icon(Icons.add),
        label: const Text('Цель'),
      ),
      body: goals.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => EmptyState(
          icon: Icons.error_outline,
          title: 'Не удалось прочитать цели',
          message: 'Попробуйте ещё раз.',
          action: TextButton(
            onPressed: () => ref.invalidate(goalsProvider),
            child: const Text('Повторить'),
          ),
        ),
        data: (items) {
          if (items.isEmpty) {
            return const EmptyState(
              key: Key('goals-empty'),
              icon: Icons.savings_outlined,
              title: 'Пока нет целей',
              message: 'Откладывайте на отпуск, технику или подушку.',
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            children: [
              Text(
                'Пополнение копилки не создаёт доход или расход.',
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
                      GoalProgressTile(
                        key: ValueKey('goal-row-${items[index].id}'),
                        goal: items[index],
                        statusKey: Key('goal-status-${items[index].id}'),
                        onTap: () => context.push(AppRoutes.goal(items[index].id)),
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
