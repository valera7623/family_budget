import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/format/russian_dates.dart';
import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/core/router/app_routes.dart';
import 'package:family_budget/features/goals/domain/goal_contribution.dart';
import 'package:family_budget/features/goals/domain/goal_rules.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';
import 'package:family_budget/features/goals/presentation/goal_providers.dart';
import 'package:family_budget/features/goals/presentation/widgets/goal_progress_tile.dart';
import 'package:family_budget/shared/widgets/app_message.dart';

class GoalDetailScreen extends ConsumerStatefulWidget {
  const GoalDetailScreen({super.key, required this.goalId});

  final int goalId;

  @override
  ConsumerState<GoalDetailScreen> createState() => _GoalDetailScreenState();
}

class _GoalDetailScreenState extends ConsumerState<GoalDetailScreen> {
  final _amountController = TextEditingController();

  var _saving = false;
  String? _amountError;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final goals = ref.watch(goalsProvider);
    final goal = _find(goals.value);
    final contributions = ref.watch(goalContributionsProvider(widget.goalId));
    return Scaffold(
      appBar: AppBar(
        title: Text(goal?.name ?? 'Цель'),
        actions: [
          if (goal != null) ...[
            IconButton(
              key: const Key('edit-goal'),
              tooltip: 'Изменить',
              onPressed: () => context.push(AppRoutes.editGoal(goal.id)),
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              key: const Key('delete-goal'),
              tooltip: 'Удалить',
              onPressed: _saving ? null : () => _deleteGoal(goal),
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ],
      ),
      body: goals.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => const Center(child: Text('Не удалось прочитать цель')),
        data: (_) {
          if (goal == null) return const Center(child: Text('Цель не найдена'));
          return _buildBody(context, goal, contributions.value ?? const []);
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, SavingsGoal goal, List<GoalContribution> contributions) {
    final scheme = Theme.of(context).colorScheme;
    final parsed = parseRublesToKopecks(_amountController.text);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        Card(
            child: GoalProgressTile(goal: goal, statusKey: const Key('goal-detail-status')),
        ),
        const SizedBox(height: 16),
        Text('Пополнение', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        TextField(
          key: const Key('contribution-amount-field'),
          controller: _amountController,
          enabled: !_saving,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: Theme.of(context).textTheme.headlineSmall,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,\s\u00A0+]')),
            LengthLimitingTextInputFormatter(16),
          ],
          decoration: InputDecoration(
            labelText: 'Сумма',
            suffixText: '₽',
            errorText: _amountError,
            helperText: parsed == null || parsed == 0 ? 'Например, 1 000' : formatKopecks(parsed),
          ),
          onChanged: (_) => setState(() => _amountError = null),
          onSubmitted: (_) => _contribute(goal),
        ),
        const SizedBox(height: 12),
        FilledButton(
          key: const Key('add-contribution'),
          onPressed: _saving ? null : () => _contribute(goal),
          child: _saving
              ? SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2, color: scheme.onPrimary),
                )
              : const Text('Пополнить'),
        ),
        const SizedBox(height: 24),
        Text('История', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        if (contributions.isEmpty)
          Text(
            'Пока нет пополнений',
            key: const Key('contributions-empty'),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          )
        else
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (var index = 0; index < contributions.length; index++) ...[
                  if (index > 0) const Divider(height: 1),
                  ListTile(
                    key: ValueKey('contribution-${contributions[index].id}'),
                    title: Text(formatKopecks(contributions[index].amountKopecks)),
                    subtitle: Text(_contributionSubtitle(contributions[index])),
                    trailing: IconButton(
                      key: Key('delete-contribution-${contributions[index].id}'),
                      tooltip: 'Удалить',
                      onPressed: _saving ? null : () => _deleteContribution(contributions[index]),
                      icon: const Icon(Icons.close),
                    ),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }

  SavingsGoal? _find(List<SavingsGoal>? goals) {
    if (goals == null) return null;
    for (final goal in goals) {
      if (goal.id == widget.goalId) return goal;
    }
    return null;
  }

  Future<void> _contribute(SavingsGoal goal) async {
    final amount = parseRublesToKopecks(_amountController.text);
    if (amount == null || amount <= 0) {
      setState(() => _amountError = 'Укажите сумму больше нуля');
      return;
    }
    setState(() => _saving = true);
    try {
      await ref.read(goalRepositoryProvider).contribute(
        ContributionDraft(goalId: goal.id, amountKopecks: amount, date: DateTime.now()),
      );
      if (!mounted) return;
      _amountController.clear();
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Пополнение добавлено')));
    } on InvalidGoalException catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, error.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, 'Не удалось пополнить цель');
    }
  }

  Future<void> _deleteContribution(GoalContribution contribution) async {
    final confirmed = await _confirm(
      title: 'Удалить пополнение?',
      message: 'Сумма копилки уменьшится на ${formatKopecks(contribution.amountKopecks)}.',
    );
    if (!confirmed || !mounted) return;
    setState(() => _saving = true);
    try {
      await ref.read(goalRepositoryProvider).deleteContribution(contribution.id);
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Пополнение удалено')));
    } on InvalidGoalException catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, error.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, 'Не удалось удалить пополнение');
    }
  }

  Future<void> _deleteGoal(SavingsGoal goal) async {
    final confirmed = await _confirm(
      title: 'Удалить цель?',
      message: 'Накопленная сумма и история пополнений исчезнут.',
    );
    if (!confirmed || !mounted) return;
    try {
      await ref.read(goalRepositoryProvider).delete(goal.id);
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      context.pop();
      messenger.showSnackBar(const SnackBar(content: Text('Цель удалена')));
    } on InvalidGoalException catch (error) {
      if (!mounted) return;
      showAppMessage(context, error.message);
    } catch (_) {
      if (!mounted) return;
      showAppMessage(context, 'Не удалось удалить цель');
    }
  }

  Future<bool> _confirm({required String title, required String message}) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Отмена')),
            FilledButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Удалить')),
          ],
        );
      },
    );
    return result == true;
  }
}

String _contributionSubtitle(GoalContribution contribution) {
  final date = formatFullDate(contribution.date);
  final comment = contribution.comment;
  if (comment == null) return date;
  return '$date · $comment';
}
