import 'package:family_budget/features/budgets/domain/budget_limit.dart';
import 'package:family_budget/features/budgets/domain/budget_rules.dart';

abstract class BudgetRepository {
  Stream<List<BudgetLimit>> watchMonth(DateTime month);

  Future<BudgetLimit?> findFor(int categoryId, int year, int month);

  Future<int> save(BudgetDraft draft);

  Future<void> delete(int id);
}
