import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/budgets/domain/budget_limit.dart';
import 'package:family_budget/features/budgets/domain/budget_progress.dart';
import 'package:family_budget/features/categories/presentation/category_providers.dart';
import 'package:family_budget/features/transactions/presentation/transaction_providers.dart';

final monthBudgetLimitsProvider = StreamProvider.family<List<BudgetLimit>, DateTime>((ref, month) {
  return ref.watch(budgetRepositoryProvider).watchMonth(month);
});

final categoryBudgetsProvider = Provider.family<AsyncValue<List<CategoryBudget>>, DateTime>((
  ref,
  month,
) {
  final categories = ref.watch(categoriesProvider);
  final limits = ref.watch(monthBudgetLimitsProvider(month));
  final transactions = ref.watch(monthTransactionsProvider(month));

  if (categories.hasError) {
    return AsyncValue.error(categories.error!, categories.stackTrace ?? StackTrace.current);
  }
  if (limits.hasError) {
    return AsyncValue.error(limits.error!, limits.stackTrace ?? StackTrace.current);
  }
  if (transactions.hasError) {
    return AsyncValue.error(transactions.error!, transactions.stackTrace ?? StackTrace.current);
  }
  final categoryList = categories.value;
  final limitList = limits.value;
  final transactionList = transactions.value;
  if (categoryList == null || limitList == null || transactionList == null) {
    return const AsyncValue.loading();
  }
  return AsyncValue.data(
    buildCategoryBudgets(
      categories: categoryList,
      limits: limitList,
      transactions: transactionList,
    ),
  );
});
