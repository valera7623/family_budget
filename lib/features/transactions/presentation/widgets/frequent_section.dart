import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/router/app_routes.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/presentation/category_providers.dart';
import 'package:family_budget/features/transactions/domain/frequent_operations.dart';
import 'package:family_budget/features/transactions/presentation/transaction_providers.dart';

class FrequentSection extends ConsumerWidget {
  const FrequentSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(allTransactionsProvider).asData?.value;
    final categories = ref.watch(categoriesProvider).asData?.value ?? const <Category>[];
    if (transactions == null || transactions.isEmpty) return const SizedBox.shrink();
    final frequent = frequentOperations(transactions);
    if (frequent.isEmpty) return const SizedBox.shrink();
    final byId = {for (final category in categories) category.id: category};

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text('Частые', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        SizedBox(
          height: 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: frequent.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final item = frequent[index];
              final category = byId[item.categoryId];
              final name = category?.name ?? 'Без категории';
              final label = item.comment == null ? name : '$name · ${item.comment}';
              return ActionChip(
                key: ValueKey('frequent-$index'),
                label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
                onPressed: () => context.push(
                  AppRoutes.repeatTransaction(
                    type: item.type,
                    categoryId: item.categoryId,
                    comment: item.comment,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
