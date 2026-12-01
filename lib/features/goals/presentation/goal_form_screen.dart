import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/format/russian_dates.dart';
import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/goals/domain/goal_rules.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';
import 'package:family_budget/shared/widgets/app_message.dart';

class GoalFormScreen extends ConsumerStatefulWidget {
  const GoalFormScreen.create({super.key}) : goalId = null;

  const GoalFormScreen.edit({super.key, required int id}) : goalId = id;

  final int? goalId;

  @override
  ConsumerState<GoalFormScreen> createState() => _GoalFormScreenState();
}

class _GoalFormScreenState extends ConsumerState<GoalFormScreen> {
  final _nameController = TextEditingController();
  final _targetController = TextEditingController();

  SavingsGoal? _existing;
  DateTime? _deadline;
  var _ready = false;
  var _missing = false;
  var _saving = false;
  String? _nameError;
  String? _targetError;

  @override
  void initState() {
    super.initState();
    final id = widget.goalId;
    if (id == null) {
      _ready = true;
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _load(id));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _targetController.dispose();
    super.dispose();
  }

  Future<void> _load(int id) async {
    final goal = await ref.read(goalRepositoryProvider).findById(id);
    if (!mounted) return;
    setState(() {
      if (goal == null) {
        _missing = true;
      } else {
        _existing = goal;
        _nameController.text = goal.name;
        _targetController.text = formatKopecksForInput(goal.targetKopecks);
        _deadline = goal.deadline;
      }
      _ready = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.goalId != null;
    return Scaffold(
      appBar: AppBar(title: Text(_missing ? 'Цель' : (isEdit ? 'Редактирование' : 'Новая цель'))),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : _missing
          ? const Center(child: Text('Цель не найдена'))
          : _buildForm(context, isEdit),
    );
  }

  Widget _buildForm(BuildContext context, bool isEdit) {
    final scheme = Theme.of(context).colorScheme;
    final parsed = parseRublesToKopecks(_targetController.text);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        TextField(
          key: const Key('goal-name-field'),
          controller: _nameController,
          autofocus: !isEdit,
          enabled: !_saving,
          textCapitalization: TextCapitalization.sentences,
          maxLength: goalNameMaxLength,
          decoration: InputDecoration(labelText: 'Название', errorText: _nameError),
          onChanged: (_) {
            if (_nameError != null) setState(() => _nameError = null);
          },
        ),
        const SizedBox(height: 8),
        TextField(
          key: const Key('goal-target-field'),
          controller: _targetController,
          enabled: !_saving,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: Theme.of(context).textTheme.headlineMedium,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,\s\u00A0+]')),
            LengthLimitingTextInputFormatter(16),
          ],
          decoration: InputDecoration(
            labelText: 'Сумма цели',
            suffixText: '₽',
            errorText: _targetError,
            helperText: parsed == null || parsed == 0 ? 'Например, 50 000' : formatKopecks(parsed),
          ),
          onChanged: (_) => setState(() => _targetError = null),
        ),
        const SizedBox(height: 8),
        ListTile(
          key: const Key('goal-deadline'),
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.event_outlined),
          title: const Text('Срок'),
          subtitle: Text(_deadline == null ? 'Не указан' : formatFullDate(_deadline!)),
          trailing: _deadline == null
              ? null
              : IconButton(
                  key: const Key('clear-goal-deadline'),
                  tooltip: 'Убрать срок',
                  onPressed: _saving ? null : () => setState(() => _deadline = null),
                  icon: const Icon(Icons.close),
                ),
          onTap: _saving ? null : _pickDeadline,
        ),
        const SizedBox(height: 24),
        FilledButton(
          key: const Key('save-goal'),
          onPressed: _saving ? null : _save,
          child: _saving
              ? SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2, color: scheme.onPrimary),
                )
              : const Text('Сохранить'),
        ),
      ],
    );
  }

  Future<void> _save() async {
    final target = parseRublesToKopecks(_targetController.text);
    final name = _nameController.text.trim();
    setState(() {
      _nameError = name.isEmpty ? 'Введите название' : null;
      _targetError = target == null || target <= 0 ? 'Укажите сумму больше нуля' : null;
    });
    if (_nameError != null || _targetError != null) return;

    setState(() => _saving = true);
    final repository = ref.read(goalRepositoryProvider);
    final isNew = _existing == null;
    try {
      if (isNew) {
        await repository.add(GoalDraft(name: name, targetKopecks: target!, deadline: _deadline));
      } else {
        await repository.update(
          id: _existing!.id,
          name: name,
          targetKopecks: target!,
          deadline: _deadline,
        );
      }
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      context.pop();
      messenger.showSnackBar(SnackBar(content: Text(isNew ? 'Цель добавлена' : 'Цель обновлена')));
    } on InvalidGoalException catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, error.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, 'Не удалось сохранить цель');
    }
  }

  Future<void> _pickDeadline() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadline ?? now,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 20, 12, 31),
    );
    if (picked == null) return;
    setState(() => _deadline = DateTime(picked.year, picked.month, picked.day));
  }
}
