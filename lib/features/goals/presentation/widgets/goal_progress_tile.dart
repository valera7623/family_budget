import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/format/russian_dates.dart';
import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/features/goals/domain/goal_progress.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';

class GoalProgressTile extends StatelessWidget {
  const GoalProgressTile({super.key, required this.goal, this.onTap, this.statusKey});

  final SavingsGoal goal;
  final VoidCallback? onTap;
  final Key? statusKey;

  @override
  Widget build(BuildContext context) {
    final status = goalStatus(savedKopecks: goal.savedKopecks, targetKopecks: goal.targetKopecks);
    final overdue = goalDeadlinePassed(goal, DateTime.now());
    final scheme = Theme.of(context).colorScheme;
    final color = overdue
        ? scheme.error
        : status == GoalStatus.active
        ? scheme.primary
        : const Color(0xFF1B5E20);
    final percent = goalPercent(savedKopecks: goal.savedKopecks, targetKopecks: goal.targetKopecks);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.savings_outlined, color: color),
                  const SizedBox(width: 12),
                  Expanded(child: Text(goal.name, style: Theme.of(context).textTheme.titleSmall)),
                  Text(
                    '$percent%',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  minHeight: 8,
                  value: goalProgressValue(
                    savedKopecks: goal.savedKopecks,
                    targetKopecks: goal.targetKopecks,
                  ),
                  color: color,
                  backgroundColor: color.withValues(alpha: 0.16),
                ),
              ),
              const SizedBox(height: 6),
              Text('${formatKopecks(goal.savedKopecks)} из ${formatKopecks(goal.targetKopecks)}'),
              const SizedBox(height: 2),
              Text(
                goalStatusText(savedKopecks: goal.savedKopecks, targetKopecks: goal.targetKopecks),
                key: statusKey,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: color),
              ),
              if (goal.deadline != null) ...[
                const SizedBox(height: 2),
                Text(
                  overdue ? 'Срок прошёл' : 'Срок: ${formatFullDate(goal.deadline!)}',
                  key: ValueKey('goal-deadline-${goal.id}'),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: overdue ? scheme.error : scheme.onSurfaceVariant,
                    fontWeight: overdue ? FontWeight.w700 : null,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
