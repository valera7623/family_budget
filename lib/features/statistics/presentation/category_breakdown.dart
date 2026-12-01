import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/presentation/category_style.dart';
import 'package:family_budget/features/statistics/domain/category_total.dart';

class CategorySliceView {
  const CategorySliceView({
    required this.categoryId,
    required this.name,
    required this.amountKopecks,
    required this.color,
    required this.percent,
    required this.icon,
  });

  final int categoryId;
  final String name;
  final int amountKopecks;
  final Color color;
  final int percent;
  final IconData icon;
}

class CategoryBreakdown extends StatelessWidget {
  const CategoryBreakdown({super.key, required this.slices, required this.emptyMessage});

  final List<CategorySliceView> slices;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    if (slices.isEmpty) {
      return Padding(
        key: const Key('stat-chart-empty'),
        padding: const EdgeInsets.symmetric(vertical: 28),
        child: Center(child: Text(emptyMessage)),
      );
    }
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        SizedBox(
          key: const Key('stat-chart'),
          height: 220,
          child: PieChart(
            PieChartData(
              centerSpaceRadius: 48,
              sectionsSpace: 2,
              startDegreeOffset: -90,
              pieTouchData: PieTouchData(enabled: false),
              sections: [
                for (final slice in slices)
                  PieChartSectionData(
                    value: slice.amountKopecks.toDouble(),
                    color: slice.color,
                    radius: 64,
                    showTitle: false,
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        for (final slice in slices)
          ListTile(
            key: ValueKey('stat-category-${slice.categoryId}'),
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor: slice.color.withValues(alpha: 0.16),
              child: Icon(slice.icon, color: slice.color, size: 20),
            ),
            title: Text(slice.name),
            subtitle: Text('${slice.percent}%'),
            trailing: Text(
              formatKopecks(slice.amountKopecks),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(color: scheme.onSurface),
            ),
          ),
      ],
    );
  }
}

CategorySliceView categorySlice({
  required int categoryId,
  required int amountKopecks,
  required int totalKopecks,
  required Category? category,
  required Color fallbackColor,
}) {
  return CategorySliceView(
    categoryId: categoryId,
    name: category?.name ?? 'Без категории',
    amountKopecks: amountKopecks,
    color: category == null ? fallbackColor : colorForCategory(category),
    percent: categorySharePercent(amountKopecks, totalKopecks),
    icon: category == null ? Icons.help_outline : iconForCategory(category),
  );
}
