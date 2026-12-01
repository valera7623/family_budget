import 'package:family_budget/core/money/cash_flow_type.dart';

class Category {
  const Category({
    required this.id,
    required this.name,
    required this.kind,
    required this.colorValue,
    required this.iconKey,
    required this.isDefault,
    required this.sortOrder,
  });

  final int id;
  final String name;
  final CashFlowType kind;
  final int colorValue;
  final String iconKey;
  final bool isDefault;
  final int sortOrder;
}
