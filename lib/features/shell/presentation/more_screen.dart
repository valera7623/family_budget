import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/router/app_routes.dart';
import 'package:family_budget/shared/widgets/app_message.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ещё')),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: Text(
              'Категории, лимиты, повторяющиеся операции, цели, статистика и настройки.',
            ),
          ),
          for (final item in _items)
            ListTile(
              key: item.tileKey,
              leading: Icon(item.icon),
              title: Text(item.title),
              subtitle: Text(item.subtitle),
              trailing: item.route == null ? const Text('Скоро') : const Icon(Icons.chevron_right),
              onTap: () {
                final route = item.route;
                if (route == null) {
                  showAppMessage(context, 'Раздел «${item.title}» будет следующим шагом');
                  return;
                }
                context.push(route);
              },
            ),
        ],
      ),
    );
  }
}

class _MoreItem {
  const _MoreItem(this.icon, this.title, this.subtitle, {this.route, this.tileKey});

  final IconData icon;
  final String title;
  final String subtitle;
  final String? route;
  final Key? tileKey;
}

const _items = [
  _MoreItem(
    Icons.category_outlined,
    'Категории',
    'Свои названия, цвета и иконки',
    route: AppRoutes.categories,
    tileKey: Key('open-categories'),
  ),
  _MoreItem(
    Icons.flag_outlined,
    'Лимиты',
    'Месячный предел по категории расходов',
    route: AppRoutes.limits,
    tileKey: Key('open-limits'),
  ),
  _MoreItem(
    Icons.event_repeat,
    'Повторяющиеся',
    'Зарплата, ЖКХ, кружок, подписка',
    route: AppRoutes.recurring,
    tileKey: Key('open-recurring'),
  ),
  _MoreItem(
    Icons.savings_outlined,
    'Цели',
    'Копилка, пополнение и прогресс',
    route: AppRoutes.goals,
    tileKey: Key('open-goals'),
  ),
  _MoreItem(
    Icons.pie_chart_outline,
    'Статистика',
    'Диаграмма и сравнение с прошлым месяцем',
    route: AppRoutes.statistics,
    tileKey: Key('open-statistics'),
  ),
  _MoreItem(
    Icons.settings_outlined,
    'Настройки',
    'Тема, экспорт JSON и резервная копия',
    route: AppRoutes.settings,
    tileKey: Key('open-settings'),
  ),
];
