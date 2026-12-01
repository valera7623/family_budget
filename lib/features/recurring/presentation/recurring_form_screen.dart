import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/presentation/category_providers.dart';
import 'package:family_budget/features/recurring/domain/recurring_confirm_mode.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';
import 'package:family_budget/features/recurring/domain/recurring_rules.dart';
import 'package:family_budget/features/recurring/presentation/recurring_providers.dart';
import 'package:family_budget/features/transactions/presentation/widgets/category_picker.dart';
import 'package:family_budget/shared/widgets/app_message.dart';

class RecurringFormScreen extends ConsumerStatefulWidget {
  const RecurringFormScreen.create({super.key}) : ruleId = null;

  const RecurringFormScreen.edit({super.key, required int id}) : ruleId = id;

  final int? ruleId;

  @override
  ConsumerState<RecurringFormScreen> createState() => _RecurringFormScreenState();
}

class _RecurringFormScreenState extends ConsumerState<RecurringFormScreen> {
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _dayController = TextEditingController();

  CashFlowType _type = CashFlowType.expense;
  RecurringConfirmMode _mode = RecurringConfirmMode.manual;
  int? _categoryId;
  var _active = true;
  RecurringRule? _existing;
  var _ready = false;
  var _missing = false;
  var _saving = false;
  String? _nameError;
  String? _amountError;
  String? _dayError;
  String? _categoryError;

  @override
  void initState() {
    super.initState();
    final id = widget.ruleId;
    if (id == null) {
      _dayController.text = DateTime.now().day.toString();
      _ready = true;
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _load(id));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _dayController.dispose();
    super.dispose();
  }

  Future<void> _load(int id) async {
    final rule = await ref.read(recurringRepositoryProvider).findById(id);
    if (!mounted) return;
    setState(() {
      if (rule == null) {
        _missing = true;
      } else {
        _existing = rule;
        _type = rule.type;
        _mode = rule.confirmMode;
        _categoryId = rule.categoryId;
        _active = rule.isActive;
        _nameController.text = rule.comment ?? '';
        _amountController.text = formatKopecksForInput(rule.amountKopecks);
        _dayController.text = rule.dayOfMonth.toString();
      }
      _ready = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.ruleId != null;
    final categories = [
      for (final category in ref.watch(categoriesProvider).value ?? const <Category>[])
        if (category.kind == _type) category,
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(_missing ? 'Правило' : (isEdit ? 'Редактирование' : 'Новое правило')),
        actions: [
          if (_existing != null)
            IconButton(
              key: const Key('delete-recurring'),
              tooltip: 'Удалить',
              onPressed: _saving ? null : _delete,
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : _missing
          ? const Center(child: Text('Правило не найдено'))
          : _buildForm(context, categories, isEdit),
    );
  }

  Widget _buildForm(BuildContext context, List<Category> categories, bool isEdit) {
    final scheme = Theme.of(context).colorScheme;
    final parsed = parseRublesToKopecks(_amountController.text);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        SegmentedButton<CashFlowType>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: CashFlowType.expense, label: Text('Расход')),
            ButtonSegment(value: CashFlowType.income, label: Text('Доход')),
          ],
          selected: {_type},
          onSelectionChanged: _saving
              ? null
              : (selection) => setState(() {
                  _type = selection.first;
                  _categoryId = null;
                }),
        ),
        const SizedBox(height: 20),
        TextField(
          key: const Key('recurring-name-field'),
          controller: _nameController,
          autofocus: !isEdit,
          enabled: !_saving,
          textCapitalization: TextCapitalization.sentences,
          maxLength: recurringNameMaxLength,
          decoration: InputDecoration(labelText: 'Название', errorText: _nameError),
          onChanged: (_) {
            if (_nameError != null) setState(() => _nameError = null);
          },
        ),
        const SizedBox(height: 8),
        TextField(
          key: const Key('recurring-amount-field'),
          controller: _amountController,
          enabled: !_saving,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: Theme.of(context).textTheme.headlineMedium,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,\s\u00A0+]')),
            LengthLimitingTextInputFormatter(16),
          ],
          decoration: InputDecoration(
            labelText: 'Сумма',
            suffixText: '₽',
            errorText: _amountError,
            helperText: parsed == null || parsed == 0 ? 'Например, 15 000' : formatKopecks(parsed),
          ),
          onChanged: (_) => setState(() => _amountError = null),
        ),
        const SizedBox(height: 8),
        TextField(
          key: const Key('recurring-day-field'),
          controller: _dayController,
          enabled: !_saving,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(2),
          ],
          decoration: InputDecoration(
            labelText: 'День месяца',
            errorText: _dayError,
            helperText: 'В коротком месяце операция встанет на последний день.',
          ),
          onChanged: (_) {
            if (_dayError != null) setState(() => _dayError = null);
          },
        ),
        const SizedBox(height: 16),
        SegmentedButton<RecurringConfirmMode>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: RecurringConfirmMode.automatic, label: Text('Автоматически')),
            ButtonSegment(value: RecurringConfirmMode.manual, label: Text('Вручную')),
          ],
          selected: {_mode},
          onSelectionChanged: _saving ? null : (selection) => setState(() => _mode = selection.first),
        ),
        const SizedBox(height: 8),
        Text(
          _mode == RecurringConfirmMode.automatic
              ? 'Операция появится сама, когда наступит этот день.'
              : 'В день платежа на главной появится кнопка подтверждения.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        Text('Категория', style: Theme.of(context).textTheme.titleSmall),
        if (_categoryError != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(_categoryError!, style: TextStyle(color: scheme.error)),
          ),
        const SizedBox(height: 8),
        CategoryPicker(
          categories: categories,
          selectedId: _categoryId,
          onSelected: _saving
              ? (_) {}
              : (id) => setState(() {
                  _categoryId = id;
                  _categoryError = null;
                }),
        ),
        if (isEdit) ...[
          const SizedBox(height: 8),
          SwitchListTile(
            key: const Key('recurring-active'),
            contentPadding: EdgeInsets.zero,
            title: const Text('Включено'),
            value: _active,
            onChanged: _saving ? null : (value) => setState(() => _active = value),
          ),
        ],
        const SizedBox(height: 24),
        FilledButton(
          key: const Key('save-recurring'),
          onPressed: _saving ? null : () => _save(categories),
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

  Future<void> _save(List<Category> categories) async {
    final amount = parseRublesToKopecks(_amountController.text);
    final day = parseDayOfMonth(_dayController.text);
    final name = _nameController.text.trim();
    final categoryId = _categoryId;
    final categoryMatches = categories.any((item) => item.id == categoryId);
    setState(() {
      _nameError = name.isEmpty ? 'Введите название' : null;
      _amountError = amount == null || amount <= 0 ? 'Укажите сумму больше нуля' : null;
      _dayError = day == null ? 'Выберите день от 1 до 31' : null;
      _categoryError = categoryId == null || !categoryMatches ? 'Выберите категорию' : null;
    });
    if (_nameError != null || _amountError != null || _dayError != null || _categoryError != null) {
      return;
    }

    setState(() => _saving = true);
    final repository = ref.read(recurringRepositoryProvider);
    final isNew = _existing == null;
    try {
      if (isNew) {
        await repository.add(
          RecurringDraft(
            name: name,
            type: _type,
            amountKopecks: amount!,
            categoryId: categoryId!,
            dayOfMonth: day!,
            confirmMode: _mode,
          ),
        );
      } else {
        await repository.update(
          RecurringRule(
            id: _existing!.id,
            type: _type,
            amountKopecks: amount!,
            categoryId: categoryId!,
            comment: name,
            dayOfMonth: day!,
            confirmMode: _mode,
            isActive: _active,
            lastAppliedYear: _existing!.lastAppliedYear,
            lastAppliedMonth: _existing!.lastAppliedMonth,
          ),
        );
      }
      ref.invalidate(recurringSyncProvider);
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      context.pop();
      messenger.showSnackBar(SnackBar(content: Text(isNew ? 'Правило добавлено' : 'Правило обновлено')));
    } on InvalidRecurringException catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, error.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, 'Не удалось сохранить правило');
    }
  }

  Future<void> _delete() async {
    final rule = _existing;
    if (rule == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Удалить правило?'),
          content: const Text('Уже внесённые операции останутся в списке.'),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Отмена')),
            FilledButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Удалить')),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;
    setState(() => _saving = true);
    try {
      await ref.read(recurringRepositoryProvider).delete(rule.id);
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      context.pop();
      messenger.showSnackBar(const SnackBar(content: Text('Правило удалено')));
    } on InvalidRecurringException catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, error.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, 'Не удалось удалить правило');
    }
  }
}
