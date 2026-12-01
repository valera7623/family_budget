import 'package:material_ui/material_ui.dart';

import 'package:family_budget/features/categories/domain/category.dart';

const categoryIcons = <String, IconData>{
  'shopping_basket': Icons.shopping_basket_outlined,
  'restaurant': Icons.restaurant_outlined,
  'bus': Icons.directions_bus_outlined,
  'home': Icons.home_outlined,
  'utilities': Icons.water_drop_outlined,
  'health': Icons.medical_services_outlined,
  'children': Icons.child_care_outlined,
  'education': Icons.school_outlined,
  'clothes': Icons.checkroom_outlined,
  'connection': Icons.wifi,
  'subscriptions': Icons.subscriptions_outlined,
  'fun': Icons.theater_comedy_outlined,
  'gift': Icons.redeem_outlined,
  'present': Icons.card_giftcard,
  'salary': Icons.payments_outlined,
  'work': Icons.work_outline,
  'interest': Icons.savings_outlined,
  'other': Icons.more_horiz,
};

IconData iconForCategory(Category category) {
  return categoryIcons[category.iconKey] ?? Icons.more_horiz;
}

Color colorForCategory(Category category) => Color(category.colorValue);
