import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/date/date_keys.dart';
import 'package:family_budget/core/format/russian_dates.dart';

class MonthSwitcher extends StatelessWidget {
  const MonthSwitcher({
    super.key,
    required this.month,
    required this.onPrevious,
    required this.onNext,
    required this.onCurrent,
  });

  final DateTime month;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onCurrent;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isCurrent = isSameMonth(month, now);
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              key: const Key('previous-month'),
              tooltip: 'Предыдущий месяц',
              onPressed: onPrevious,
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: Text(
                formatMonthTitle(month),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            IconButton(
              key: const Key('next-month'),
              tooltip: 'Следующий месяц',
              onPressed: onNext,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        if (!isCurrent)
          TextButton(
            key: const Key('current-month'),
            onPressed: onCurrent,
            child: const Text('К текущему месяцу'),
          ),
      ],
    );
  }
}
