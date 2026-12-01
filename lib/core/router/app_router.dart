import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/budgets/presentation/budget_form_screen.dart';
import 'package:family_budget/features/budgets/presentation/budget_list_screen.dart';
import 'package:family_budget/features/categories/presentation/category_form_screen.dart';
import 'package:family_budget/features/recurring/presentation/recurring_form_screen.dart';
import 'package:family_budget/features/recurring/presentation/recurring_list_screen.dart';
import 'package:family_budget/features/categories/presentation/category_list_screen.dart';
import 'package:family_budget/features/goals/presentation/goal_detail_screen.dart';
import 'package:family_budget/features/goals/presentation/goal_form_screen.dart';
import 'package:family_budget/features/goals/presentation/goal_list_screen.dart';
import 'package:family_budget/features/home/presentation/home_screen.dart';
import 'package:family_budget/features/settings/presentation/data_policy_screen.dart';
import 'package:family_budget/features/settings/presentation/settings_screen.dart';
import 'package:family_budget/features/shell/presentation/app_shell.dart';
import 'package:family_budget/features/shell/presentation/more_screen.dart';
import 'package:family_budget/features/shell/presentation/not_found_screen.dart';
import 'package:family_budget/features/statistics/presentation/statistics_screen.dart';
import 'package:family_budget/features/transactions/presentation/transaction_form_screen.dart';
import 'package:family_budget/features/transactions/presentation/transaction_list_screen.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

GoRouter buildAppRouter() {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    errorBuilder: (context, state) => const NotFoundScreen(),
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/transactions',
                builder: (context, state) => const TransactionListScreen(),
                routes: [
                  GoRoute(
                    path: 'new',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) {
                      final type = state.uri.queryParameters['type'] == 'income'
                          ? CashFlowType.income
                          : CashFlowType.expense;
                      final categoryId = int.tryParse(state.uri.queryParameters['category'] ?? '');
                      return TransactionFormScreen.create(
                        type: type,
                        categoryId: categoryId,
                        comment: state.uri.queryParameters['comment'],
                      );
                    },
                  ),
                  GoRoute(
                    path: ':id',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) {
                      final id = int.tryParse(state.pathParameters['id'] ?? '');
                      return TransactionFormScreen.edit(id: id ?? -1);
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/more',
                builder: (context, state) => const MoreScreen(),
                routes: [
                  GoRoute(
                    path: 'categories',
                    builder: (context, state) => const CategoryListScreen(),
                    routes: [
                      GoRoute(
                        path: 'new',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (context, state) {
                          final kind = state.uri.queryParameters['type'] == 'income'
                              ? CashFlowType.income
                              : CashFlowType.expense;
                          return CategoryFormScreen.create(kind: kind);
                        },
                      ),
                      GoRoute(
                        path: ':id',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (context, state) {
                          final id = int.tryParse(state.pathParameters['id'] ?? '');
                          return CategoryFormScreen.edit(id: id ?? -1);
                        },
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'limits',
                    builder: (context, state) => const BudgetListScreen(),
                    routes: [
                      GoRoute(
                        path: ':categoryId',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (context, state) {
                          final id = int.tryParse(state.pathParameters['categoryId'] ?? '');
                          final now = DateTime.now();
                          final year = int.tryParse(state.uri.queryParameters['year'] ?? '') ?? now.year;
                          final month = int.tryParse(state.uri.queryParameters['month'] ?? '') ?? now.month;
                          return BudgetFormScreen(categoryId: id ?? -1, year: year, month: month);
                        },
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'recurring',
                    builder: (context, state) => const RecurringListScreen(),
                    routes: [
                      GoRoute(
                        path: 'new',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (context, state) => const RecurringFormScreen.create(),
                      ),
                      GoRoute(
                        path: ':id',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (context, state) {
                          final id = int.tryParse(state.pathParameters['id'] ?? '');
                          return RecurringFormScreen.edit(id: id ?? -1);
                        },
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'goals',
                    builder: (context, state) => const GoalListScreen(),
                    routes: [
                      GoRoute(
                        path: 'new',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (context, state) => const GoalFormScreen.create(),
                      ),
                      GoRoute(
                        path: ':id',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (context, state) {
                          final id = int.tryParse(state.pathParameters['id'] ?? '');
                          return GoalDetailScreen(goalId: id ?? -1);
                        },
                        routes: [
                          GoRoute(
                            path: 'edit',
                            parentNavigatorKey: rootNavigatorKey,
                            builder: (context, state) {
                              final id = int.tryParse(state.pathParameters['id'] ?? '');
                              return GoalFormScreen.edit(id: id ?? -1);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'statistics',
                    builder: (context, state) => const StatisticsScreen(),
                  ),
                  GoRoute(
                    path: 'settings',
                    builder: (context, state) => const SettingsScreen(),
                    routes: [
                      GoRoute(
                        path: 'policy',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (context, state) => const DataPolicyScreen(),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
