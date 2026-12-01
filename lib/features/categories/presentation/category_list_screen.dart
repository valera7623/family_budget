import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/router/app_routes.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/presentation/category_providers.dart';
import 'package:family_budget/features/categories/presentation/category_style.dart';
import 'package:family_budget/shared/widgets/empty_state.dart';

class CategoryListScreen extends ConsumerStatefulWidget {
  const CategoryListScreen({super.key});

  @override
  ConsumerState<CategoryListScreen> createState() => _CategoryListScreenState();
}

class _CategoryListScreenState extends ConsumerState<CategoryListScreen> {
  CashFlowType _kind = CashFlowType.expense;

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider);
    final visible = [
      for (final category in categories.value ?? const <Category>[])
        if (category.kind == _kind) category,
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Категории')),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('add-category'),
        onPressed: () => context.push(AppRoutes.newCategory(_kind)),
        icon: const Icon(Icons.add),
        label: const Text('Категория'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: SegmentedButton<CashFlowType>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: CashFlowType.expense, label: Text('Расходы')),
                ButtonSegment(value: CashFlowType.income, label: Text('Доходы')),
              ],
              selected: {_kind},
              onSelectionChanged: (selection) => setState(() => _kind = selection.first),
            ),
          ),
          Expanded(
            child: categories.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => EmptyState(
                icon: Icons.error_outline,
                title: 'Не удалось прочитать категории',
                message: 'Попробуйте ещё раз.',
                action: TextButton(
                  onPressed: () => ref.invalidate(categoriesProvider),
                  child: const Text('Повторить'),
                ),
              ),
              data: (_) {
                if (visible.isEmpty) {
                  return const EmptyState(
                    icon: Icons.category_outlined,
                    title: 'Нет категорий',
                    message: 'Добавьте свою категорию кнопкой внизу.',
                  );
                }
                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
                  children: [
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          for (var index = 0; index < visible.length; index++) ...[
                            if (index > 0) const Divider(height: 1),
                            _CategoryRow(category: visible[index]),
                          ],
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.category});

  final Category category;

  @override
  Widget build(BuildContext context) {
    final color = colorForCategory(category);
    return ListTile(
      key: ValueKey('category-row-${category.id}'),
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.16),
        child: Icon(iconForCategory(category), color: color, size: 20),
      ),
      title: Text(category.name),
      subtitle: category.isDefault ? null : const Text('Своя'),
      onTap: () => context.push(AppRoutes.category(category.id)),
    );
  }
}
