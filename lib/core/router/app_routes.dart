import 'package:family_budget/core/money/cash_flow_type.dart';

abstract final class AppRoutes {
  static const home = '/';
  static const transactions = '/transactions';
  static const more = '/more';
  static const categories = '/more/categories';
  static const limits = '/more/limits';
  static const recurring = '/more/recurring';
  static const newRecurring = '/more/recurring/new';
  static const goals = '/more/goals';
  static const newGoal = '/more/goals/new';
  static const statistics = '/more/statistics';
  static const settings = '/more/settings';
  static const dataPolicy = '/more/settings/policy';

  static String newTransaction(CashFlowType type) {
    final name = type == CashFlowType.income ? 'income' : 'expense';
    return '$transactions/new?type=$name';
  }

  static String repeatTransaction({
    required CashFlowType type,
    required int categoryId,
    String? comment,
  }) {
    final name = type == CashFlowType.income ? 'income' : 'expense';
    return Uri(
      path: '$transactions/new',
      queryParameters: {
        'type': name,
        'category': '$categoryId',
        if (comment != null && comment.isNotEmpty) 'comment': comment,
      },
    ).toString();
  }

  static String transaction(int id) => '$transactions/$id';

  static String newCategory(CashFlowType type) {
    final name = type == CashFlowType.income ? 'income' : 'expense';
    return '$categories/new?type=$name';
  }

  static String category(int id) => '$categories/$id';

  static String limit(int categoryId, DateTime month) {
    return '$limits/$categoryId?year=${month.year}&month=${month.month}';
  }

  static String recurringRule(int id) => '$recurring/$id';

  static String goal(int id) => '$goals/$id';

  static String editGoal(int id) => '$goals/$id/edit';
}
