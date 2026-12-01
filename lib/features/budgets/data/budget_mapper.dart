import 'package:family_budget/features/budgets/data/budget_limit_record.dart';
import 'package:family_budget/features/budgets/domain/budget_limit.dart';

BudgetLimit toBudgetLimit(BudgetLimitRecord row) {
  return BudgetLimit(
    id: row.id,
    categoryId: row.categoryId,
    year: row.year,
    month: row.month,
    limitKopecks: row.limitKopecks,
  );
}
