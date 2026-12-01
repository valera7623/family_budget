import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/router/app_routes.dart';
import 'package:family_budget/features/goals/domain/goal_progress.dart';
import 'package:family_budget/features/goals/presentation/goal_providers.dart';
import 'package:family_budget/features/goals/presentation/widgets/goal_progress_tile.dart';

class GoalHomeSection extends ConsumerWidget {
  const GoalHomeSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final open = [
      for (final goal in ref.watch(goalsProvider).asData?.value ?? const [])
        if (isGoalOpen(goal)) goal,
    ];
    if (open.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        const SizedBox(height: 28),
        Row(
          children: [
            Expanded(
              child: Text(
                'Цели',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            TextButton(
              key: const Key('open-goal-list'),
              onPressed: () => context.push(AppRoutes.goals),
              child: const Text('Все'),
            ),
          ],
        ),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (var index = 0; index < open.length; index++) ...[
                if (index > 0) const Divider(height: 1),
                GoalProgressTile(
                  key: ValueKey('goal-home-${open[index].id}'),
                  goal: open[index],
                  onTap: () => context.push(AppRoutes.goal(open[index].id)),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
