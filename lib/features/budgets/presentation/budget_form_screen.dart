import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/format/russian_dates.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/budgets/domain/budget_limit.dart';
import 'package:family_budget/features/budgets/domain/budget_rules.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/shared/widgets/app_message.dart';

class BudgetFormScreen extends ConsumerStatefulWidget {
  const BudgetFormScreen({
    super.key,
    required this.categoryId,
    required this.year,
    required this.month,
  });

  final int categoryId;
  final int year;
  final int month;

  @override
  ConsumerState<BudgetFormScreen> createState() => _BudgetFormScreenState();
}

class _BudgetFormScreenState extends ConsumerState<BudgetFormScreen> {
  final _amountController = TextEditingController();

  Category? _category;
  BudgetLimit? _existing;
  var _ready = false;
  String? _missingMessage;
  var _saving = false;
  String? _amountError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final category = await ref.read(categoryRepositoryProvider).findById(widget.categoryId);
    final limit = await ref
        .read(budgetRepositoryProvider)
        .findFor(widget.categoryId, widget.year, widget.month);
    if (!mounted) return;
    setState(() {
      final validMonth = widget.month >= 1 && widget.month <= 12;
      if (!validMonth) {
        _missingMessage = 'Некорректный месяц';
      } else if (category == null) {
        _missingMessage = 'Категория не найдена';
      } else if (category.kind != CashFlowType.expense) {
        _missingMessage = 'Лимит можно задать только для расходов';
      } else {
        _category = category;
        _existing = limit;
        if (limit != null) {
          _amountController.text = formatKopecksForInput(limit.limitKopecks);
        }
      }
      _ready = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final category = _category;
    return Scaffold(
      appBar: AppBar(
        title: Text(_missingMessage != null || category == null ? 'Лимит' : category.name),
        actions: [
          if (_existing != null)
            IconButton(
              key: const Key('delete-limit'),
              tooltip: 'Удалить',
              onPressed: _saving ? null : _delete,
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : _missingMessage != null
          ? Center(child: Text(_missingMessage!))
          : _buildForm(context, category!),
    );
  }

  Widget _buildForm(BuildContext context, Category category) {
    final scheme = Theme.of(context).colorScheme;
    final parsed = parseRublesToKopecks(_amountController.text);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        Text(
          formatMonthTitle(DateTime(widget.year, widget.month)),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 4),
        Text(
          'Месячный предел для категории «${category.name}»',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 20),
        TextField(
          key: const Key('limit-amount-field'),
          controller: _amountController,
          autofocus: _existing == null,
          enabled: !_saving,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.done,
          style: Theme.of(context).textTheme.headlineMedium,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,\s\u00A0+]')),
            LengthLimitingTextInputFormatter(16),
          ],
          decoration: InputDecoration(
            labelText: 'Лимит',
            suffixText: '₽',
            errorText: _amountError,
            helperText: parsed == null || parsed == 0 ? 'Например, 15 000' : formatKopecks(parsed),
          ),
          onChanged: (_) => setState(() => _amountError = null),
          onSubmitted: (_) => _save(),
        ),
        const SizedBox(height: 24),
        FilledButton(
          key: const Key('save-limit'),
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
    final amount = parseRublesToKopecks(_amountController.text);
    if (amount == null || amount <= 0) {
      setState(() => _amountError = 'Укажите сумму больше нуля');
      return;
    }
    setState(() => _saving = true);
    try {
      await ref.read(budgetRepositoryProvider).save(
        BudgetDraft(
          categoryId: widget.categoryId,
          year: widget.year,
          month: widget.month,
          limitKopecks: amount,
        ),
      );
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      context.pop();
      messenger.showSnackBar(const SnackBar(content: Text('Лимит сохранён')));
    } on InvalidBudgetException catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, error.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, 'Не удалось сохранить лимит');
    }
  }

  Future<void> _delete() async {
    final existing = _existing;
    if (existing == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Удалить лимит?'),
          content: const Text('Прогресс этой категории за месяц исчезнет.'),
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
      await ref.read(budgetRepositoryProvider).delete(existing.id);
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      context.pop();
      messenger.showSnackBar(const SnackBar(content: Text('Лимит удалён')));
    } on InvalidBudgetException catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, error.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, 'Не удалось удалить лимит');
    }
  }
}
