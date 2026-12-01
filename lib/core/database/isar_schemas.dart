import 'package:isar_community/isar.dart';

import 'package:family_budget/features/budgets/data/budget_limit_record.dart';
import 'package:family_budget/features/categories/data/category_record.dart';
import 'package:family_budget/features/goals/data/goal_contribution_record.dart';
import 'package:family_budget/features/goals/data/goal_record.dart';
import 'package:family_budget/features/recurring/data/recurring_rule_record.dart';
import 'package:family_budget/features/settings/data/app_setting_record.dart';
import 'package:family_budget/features/transactions/data/transaction_record.dart';

const isarSchemas = <CollectionSchema<dynamic>>[
  TransactionRecordSchema,
  CategoryRecordSchema,
  BudgetLimitRecordSchema,
  RecurringRuleRecordSchema,
  GoalRecordSchema,
  GoalContributionRecordSchema,
  AppSettingRecordSchema,
];
