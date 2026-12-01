import 'package:family_budget/core/money/money.dart';

class InvalidGoalException implements Exception {
  const InvalidGoalException(this.message);

  final String message;

  @override
  String toString() => message;
}

const goalNameMaxLength = 80;
const goalCommentMaxLength = 200;

class GoalDraft {
  const GoalDraft({required this.name, required this.targetKopecks, this.deadline});

  final String name;
  final int targetKopecks;
  final DateTime? deadline;
}

class ContributionDraft {
  const ContributionDraft({
    required this.goalId,
    required this.amountKopecks,
    required this.date,
    this.comment,
  });

  final int goalId;
  final int amountKopecks;
  final DateTime date;
  final String? comment;
}

String normalizeGoalName(String raw) {
  final name = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (name.isEmpty) {
    throw const InvalidGoalException('Введите название');
  }
  if (name.length > goalNameMaxLength) {
    throw const InvalidGoalException('Название длиннее $goalNameMaxLength символов');
  }
  return name;
}

String? normalizeGoalComment(String? raw) {
  final comment = raw?.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (comment == null || comment.isEmpty) return null;
  if (comment.length > goalCommentMaxLength) {
    throw const InvalidGoalException('Комментарий длиннее $goalCommentMaxLength символов');
  }
  return comment;
}

void ensureValidTarget(int targetKopecks) {
  if (targetKopecks <= 0 || targetKopecks > maxAmountKopecks) {
    throw const InvalidGoalException('Укажите сумму больше нуля');
  }
}

void ensureValidContribution(int amountKopecks) {
  if (amountKopecks <= 0 || amountKopecks > maxAmountKopecks) {
    throw const InvalidGoalException('Укажите сумму больше нуля');
  }
}
