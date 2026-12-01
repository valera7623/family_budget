import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/router/app_routes.dart';
import 'package:family_budget/features/recurring/domain/recurring_schedule.dart';
import 'package:family_budget/features/recurring/presentation/recurring_providers.dart';
import 'package:family_budget/features/recurring/presentation/widgets/recurring_rule_tile.dart';

class RecurringPendingSection extends ConsumerWidget {
  const RecurringPendingSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pending = pendingRecurring(
      ref.watch(recurringRulesProvider).asData?.value ?? const [],
      DateTime.now(),
    );
    if (pending.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 28),
        Text('Подтвердить', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (var index = 0; index < pending.length; index++) ...[
                if (index > 0) const Divider(height: 1),
                RecurringRuleTile(
                  key: ValueKey('recurring-pending-${pending[index].id}'),
                  rule: pending[index],
                  pending: true,
                  onOpen: () => context.push(AppRoutes.recurringRule(pending[index].id)),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
