import 'dart:async';

import 'package:family_budget/core/date/date_keys.dart';
import 'package:family_budget/features/recurring/domain/recurring_confirm_mode.dart';
import 'package:family_budget/features/recurring/domain/recurring_repository.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';
import 'package:family_budget/features/recurring/domain/recurring_rules.dart';
import 'package:family_budget/features/recurring/domain/recurring_schedule.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:family_budget/features/transactions/domain/transaction_repository.dart';
import 'package:family_budget/features/transactions/domain/transaction_rules.dart';

class RecurringScheduler {
  RecurringScheduler({required this.rules, required this.transactions});

  final RecurringRepository rules;
  final TransactionRepository transactions;
  Future<void> _queue = Future<void>.value();

  Future<int> applyDueAutomatic(DateTime today) {
    return _enqueue(() => _applyDueAutomatic(dateOnly(today)));
  }

  Future<void> confirm(int id, DateTime today) {
    return _enqueue(() => _confirm(id, dateOnly(today)));
  }

  Future<void> skip(int id, DateTime today) {
    return _enqueue(() => _skip(id, dateOnly(today)));
  }

  Future<T> _enqueue<T>(Future<T> Function() action) {
    final completer = Completer<T>();
    _queue = _queue.then((_) async {
      try {
        completer.complete(await action());
      } catch (error, stackTrace) {
        completer.completeError(error, stackTrace);
      }
    });
    return completer.future;
  }

  Future<int> _applyDueAutomatic(DateTime today) async {
    final snapshot = await rules.loadAll();
    var posted = 0;
    for (final rule in snapshot) {
      if (rule.confirmMode != RecurringConfirmMode.automatic) continue;
      if (!isRecurringDue(rule, today)) continue;
      try {
        await _post(rule, today);
        posted++;
      } on InvalidTransactionException {
        continue;
      }
    }
    return posted;
  }

  Future<void> _confirm(int id, DateTime today) async {
    final rule = await _dueRule(id, today);
    try {
      await _post(rule, today);
    } on InvalidTransactionException {
      throw const InvalidRecurringException('Выберите категорию');
    }
  }

  Future<void> _skip(int id, DateTime today) async {
    final rule = await _dueRule(id, today);
    if (rule.confirmMode != RecurringConfirmMode.manual) {
      throw const InvalidRecurringException('Автоматическая операция вносится сама');
    }
    await rules.markApplied(rule.id, today.year, today.month);
  }

  Future<RecurringRule> _dueRule(int id, DateTime today) async {
    final rule = await rules.findById(id);
    if (rule == null) {
      throw const InvalidRecurringException('Правило не найдено');
    }
    if (!rule.isActive) {
      throw const InvalidRecurringException('Правило выключено');
    }
    if (isAppliedInMonth(rule, today)) {
      throw const InvalidRecurringException('Уже обработано в этом месяце');
    }
    if (!isRecurringDue(rule, today)) {
      throw const InvalidRecurringException('День этой операции ещё не наступил');
    }
    return rule;
  }

  Future<void> _post(RecurringRule rule, DateTime today) async {
    await transactions.add(
      TransactionDraft(
        type: rule.type,
        amountKopecks: rule.amountKopecks,
        categoryId: rule.categoryId,
        date: recurringDate(today.year, today.month, rule.dayOfMonth),
        comment: rule.comment,
      ),
    );
    await rules.markApplied(rule.id, today.year, today.month);
  }
}
