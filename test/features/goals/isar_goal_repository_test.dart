import 'dart:io';

import 'package:family_budget/core/database/isar_schemas.dart';
import 'package:family_budget/features/goals/data/isar_goal_repository.dart';
import 'package:family_budget/features/goals/domain/goal_rules.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';

import '../../support/isar_core.dart';

void main() {
  late Directory directory;
  late Isar isar;
  late IsarGoalRepository goals;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeTestIsar();
  });

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('family_budget_goals');
    isar = await Isar.open(isarSchemas, directory: directory.path, name: 'goals');
    goals = IsarGoalRepository(isar);
  });

  tearDown(() async {
    await isar.close(deleteFromDisk: true);
    if (directory.existsSync()) directory.deleteSync(recursive: true);
  });

  test('пополнения складываются в сумму цели и удаляются вместе с ней', () async {
    expect(
      () => goals.add(const GoalDraft(name: ' ', targetKopecks: 100000)),
      throwsA(isA<InvalidGoalException>()),
    );
    expect(
      () => goals.add(const GoalDraft(name: 'Отпуск', targetKopecks: 0)),
      throwsA(isA<InvalidGoalException>()),
    );

    final id = await goals.add(const GoalDraft(name: '  Отпуск  ', targetKopecks: 1000000));
    expect((await goals.findById(id))?.name, 'Отпуск');
    expect((await goals.findById(id))?.savedKopecks, 0);

    final first = await goals.contribute(
      ContributionDraft(goalId: id, amountKopecks: 250000, date: DateTime(2026, 11, 1)),
    );
    final second = await goals.contribute(
      ContributionDraft(goalId: id, amountKopecks: 800000, date: DateTime(2026, 11, 30), comment: '  премия '),
    );
    expect((await goals.findById(id))?.savedKopecks, 1050000);
    final history = await goals.watchContributions(id).first;
    expect(history.map((item) => item.id), [second, first]);
    expect(history.first.comment, 'премия');

    await goals.update(id: id, name: 'Море', targetKopecks: 2000000, deadline: null);
    expect((await goals.findById(id))?.savedKopecks, 1050000);
    expect((await goals.findById(id))?.name, 'Море');

    await goals.deleteContribution(second);
    expect((await goals.findById(id))?.savedKopecks, 250000);
    expect((await goals.watchContributions(id).first).single.id, first);

    await goals.delete(id);
    expect(await goals.findById(id), isNull);
    expect(await goals.watchContributions(id).first, isEmpty);
    expect(() => goals.contribute(
      ContributionDraft(goalId: id, amountKopecks: 100, date: DateTime(2026, 11, 30)),
    ), throwsA(isA<InvalidGoalException>()));
  });
}
