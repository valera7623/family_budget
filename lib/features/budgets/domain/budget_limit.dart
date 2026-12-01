class BudgetLimit {
  const BudgetLimit({
    required this.id,
    required this.categoryId,
    required this.year,
    required this.month,
    required this.limitKopecks,
  });

  final int id;
  final int categoryId;
  final int year;
  final int month;
  final int limitKopecks;
}
