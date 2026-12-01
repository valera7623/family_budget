class SavingsGoal {
  const SavingsGoal({
    required this.id,
    required this.name,
    required this.targetKopecks,
    required this.savedKopecks,
    required this.deadline,
    required this.createdAt,
  });

  final int id;
  final String name;
  final int targetKopecks;
  final int savedKopecks;
  final DateTime? deadline;
  final DateTime createdAt;

  int get progressKopecks => savedKopecks;
}
