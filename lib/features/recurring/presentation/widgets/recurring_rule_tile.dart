import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';
import 'package:family_budget/features/recurring/domain/recurring_rules.dart';
import 'package:family_budget/features/recurring/domain/recurring_schedule.dart';
import 'package:family_budget/features/recurring/presentation/recurring_providers.dart';
import 'package:family_budget/shared/widgets/app_message.dart';

Future<void> confirmRecurring(WidgetRef ref, BuildContext context, RecurringRule rule) {
  return _act(
    ref,
    context,
    () => ref.read(recurringSchedulerProvider).confirm(rule.id, DateTime.now()),
    '«${recurringTitle(rule)}» внесено',
  );
}

Future<void> skipRecurring(WidgetRef ref, BuildContext context, RecurringRule rule) {
  return _act(
    ref,
    context,
    () => ref.read(recurringSchedulerProvider).skip(rule.id, DateTime.now()),
    '«${recurringTitle(rule)}» пропущено в этом месяце',
  );
}

Future<void> _act(
  WidgetRef ref,
  BuildContext context,
  Future<void> Function() action,
  String success,
) async {
  try {
    await action();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(success)));
  } on InvalidRecurringException catch (error) {
    if (!context.mounted) return;
    showAppMessage(context, error.message);
  } catch (_) {
    if (!context.mounted) return;
    showAppMessage(context, 'Не удалось обработать повторяющуюся операцию');
  }
}

class RecurringRuleTile extends ConsumerWidget {
  const RecurringRuleTile({
    super.key,
    required this.rule,
    required this.pending,
    this.onOpen,
  });

  final RecurringRule rule;
  final bool pending;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final amountColor = switch (rule.type) {
      CashFlowType.expense => scheme.error,
      CashFlowType.income => scheme.primary,
    };
    final signed = rule.type == CashFlowType.income ? rule.amountKopecks : -rule.amountKopecks;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: onOpen,
            child: Row(
              children: [
                Icon(
                  rule.type == CashFlowType.income ? Icons.south_west : Icons.north_east,
                  color: amountColor,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(recurringTitle(rule), style: Theme.of(context).textTheme.titleSmall),
                      const SizedBox(height: 2),
                      Text(
                        recurringSubtitle(rule),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  formatKopecks(signed, signed: true),
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: amountColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          if (pending) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    key: Key('skip-recurring-${rule.id}'),
                    onPressed: () => skipRecurring(ref, context, rule),
                    child: const Text('Пропустить'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton(
                    key: Key('confirm-recurring-${rule.id}'),
                    onPressed: () => confirmRecurring(ref, context, rule),
                    child: const Text('Внести'),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
