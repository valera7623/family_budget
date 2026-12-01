import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/date/date_keys.dart';
import 'package:family_budget/core/format/russian_dates.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/presentation/category_providers.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:family_budget/features/transactions/domain/transaction_rules.dart';
import 'package:family_budget/features/transactions/presentation/transaction_messages.dart';
import 'package:family_budget/features/transactions/presentation/widgets/category_picker.dart';
import 'package:family_budget/shared/media/photo_storage.dart';
import 'package:family_budget/shared/widgets/app_message.dart';
import 'package:family_budget/shared/widgets/stored_photo.dart';

class TransactionFormScreen extends ConsumerStatefulWidget {
  const TransactionFormScreen.create({
    super.key,
    required CashFlowType type,
    this.categoryId,
    this.comment,
  }) : transactionId = null,
       initialType = type;

  const TransactionFormScreen.edit({super.key, required int id})
    : transactionId = id,
      initialType = null,
      categoryId = null,
      comment = null;

  final int? transactionId;
  final CashFlowType? initialType;
  final int? categoryId;
  final String? comment;

  @override
  ConsumerState<TransactionFormScreen> createState() => _TransactionFormScreenState();
}

class _TransactionFormScreenState extends ConsumerState<TransactionFormScreen> {
  final _amountController = TextEditingController();
  final _commentController = TextEditingController();

  late CashFlowType _type = widget.initialType ?? CashFlowType.expense;
  DateTime _date = dateOnly(DateTime.now());
  int? _categoryId;
  String? _photoPath;
  String? _persistedPhoto;
  var _saved = false;
  FinanceTransaction? _existing;
  var _ready = false;
  var _missing = false;
  var _saving = false;
  String? _amountError;
  String? _categoryError;

  @override
  void initState() {
    super.initState();
    final id = widget.transactionId;
    if (id == null) {
      _categoryId = widget.categoryId;
      _commentController.text = widget.comment ?? '';
      _ready = true;
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _load(id));
  }

  @override
  void dispose() {
    if (!_saved && _photoPath != null && _photoPath != _persistedPhoto) {
      unawaited(PhotoStorage().delete(_photoPath));
    }
    _amountController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _load(int id) async {
    final transaction = await ref.read(transactionRepositoryProvider).findById(id);
    if (!mounted) return;
    setState(() {
      if (transaction == null) {
        _missing = true;
      } else {
        _existing = transaction;
        _type = transaction.type;
        _date = transaction.date;
        _categoryId = transaction.categoryId;
        _amountController.text = formatKopecksForInput(transaction.amountKopecks);
        _commentController.text = transaction.comment ?? '';
        _photoPath = transaction.receiptPhotoPath;
        _persistedPhoto = transaction.receiptPhotoPath;
      }
      _ready = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_title),
        actions: [
          if (_existing != null)
            IconButton(
              key: const Key('delete-transaction'),
              tooltip: 'Удалить',
              onPressed: _saving ? null : _delete,
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : _missing
          ? const Center(child: Text('Операция не найдена'))
          : _buildForm(context),
    );
  }

  String get _title {
    if (_missing) return 'Операция';
    if (widget.transactionId != null) return 'Редактирование';
    return _type.newTitle;
  }

  Widget _buildForm(BuildContext context) {
    final categories = ref.watch(categoriesProvider);
    final visible = [
      for (final category in categories.value ?? const <Category>[])
        if (category.kind == _type) category,
    ];
    final parsed = parseRublesToKopecks(_amountController.text);
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        SegmentedButton<CashFlowType>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(
              value: CashFlowType.expense,
              label: Text('Расход'),
              icon: Icon(Icons.remove),
            ),
            ButtonSegment(
              value: CashFlowType.income,
              label: Text('Доход'),
              icon: Icon(Icons.add),
            ),
          ],
          selected: {_type},
          onSelectionChanged: _saving ? null : (selection) => _setType(selection.first),
        ),
        const SizedBox(height: 20),
        TextField(
          key: const Key('amount-field'),
          controller: _amountController,
          autofocus: widget.transactionId == null,
          enabled: !_saving,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.done,
          style: Theme.of(context).textTheme.headlineMedium,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,\s\u00A0+]')),
            LengthLimitingTextInputFormatter(16),
          ],
          decoration: InputDecoration(
            labelText: 'Сумма',
            suffixText: '₽',
            errorText: _amountError,
            helperText: parsed == null || parsed == 0
                ? 'Например, 1 500,50'
                : formatKopecks(parsed),
          ),
          onChanged: (_) {
            if (_amountError != null) setState(() => _amountError = null);
          },
          onSubmitted: (_) => _save(),
        ),
        const SizedBox(height: 20),
        Text('Категория', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        if (categories.isLoading && visible.isEmpty)
          const Padding(
            padding: EdgeInsets.all(12),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (categories.hasError && visible.isEmpty)
          const Text('Не удалось загрузить категории')
        else
          CategoryPicker(
            categories: visible,
            selectedId: _categoryId,
            onSelected: (id) => setState(() {
              _categoryId = id;
              _categoryError = null;
            }),
          ),
        if (_categoryError != null) ...[
          const SizedBox(height: 8),
          Text(_categoryError!, style: TextStyle(color: scheme.error)),
        ],
        const SizedBox(height: 12),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.calendar_today_outlined),
          title: const Text('Дата'),
          subtitle: Text(formatFullDate(_date)),
          onTap: _saving ? null : _pickDate,
        ),
        TextField(
          controller: _commentController,
          enabled: !_saving,
          textCapitalization: TextCapitalization.sentences,
          minLines: 1,
          maxLines: 3,
          maxLength: commentMaxLength,
          decoration: const InputDecoration(
            labelText: 'Комментарий',
            hintText: 'Необязательно',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 16),
        Text('Фото чека', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Material(
          color: scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(20),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            key: const Key('receipt-photo'),
            onTap: _saving ? null : _pickPhoto,
            child: AspectRatio(
              aspectRatio: 16 / 7,
              child: _photoPath == null
                  ? const Center(child: Icon(Icons.receipt_long_outlined, size: 42))
                  : StoredPhoto(relativePath: _photoPath),
            ),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton(
          key: const Key('save-transaction'),
          onPressed: _saving ? null : _save,
          child: _saving
              ? SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: scheme.onPrimary,
                  ),
                )
              : const Text('Сохранить'),
        ),
      ],
    );
  }

  void _setType(CashFlowType type) {
    if (type == _type) return;
    final categories = ref.read(categoriesProvider).value ?? const <Category>[];
    Category? selected;
    for (final category in categories) {
      if (category.id == _categoryId) {
        selected = category;
        break;
      }
    }
    setState(() {
      _type = type;
      if (selected == null || selected.kind != type) _categoryId = null;
      _categoryError = null;
    });
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 2, 12, 31),
    );
    if (picked == null) return;
    setState(() => _date = dateOnly(picked));
  }

  Future<void> _save() async {
    final amount = parseRublesToKopecks(_amountController.text);
    final categoryId = _categoryId;
    if (amount == null || amount <= 0 || categoryId == null) {
      setState(() {
        _amountError = amount == null || amount <= 0 ? 'Укажите сумму больше нуля' : null;
        _categoryError = categoryId == null ? 'Выберите категорию' : null;
      });
      return;
    }

    setState(() => _saving = true);
    final repository = ref.read(transactionRepositoryProvider);
    final comment = _commentController.text;
    try {
      final isNew = _existing == null;
      if (isNew) {
        await repository.add(
          TransactionDraft(
            type: _type,
            amountKopecks: amount,
            categoryId: categoryId,
            date: _date,
            comment: comment,
            receiptPhotoPath: _photoPath,
          ),
        );
      } else {
        await repository.update(
          FinanceTransaction(
            id: _existing!.id,
            type: _type,
            amountKopecks: amount,
            categoryId: categoryId,
            date: _date,
            comment: comment,
            receiptPhotoPath: _photoPath,
          ),
        );
      }
      if (_persistedPhoto != null && _persistedPhoto != _photoPath) {
        await ref.read(photoStorageProvider).delete(_persistedPhoto);
      }
      _saved = true;
      _persistedPhoto = _photoPath;
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      final text = isNew ? _type.savedTitle : 'Операция обновлена';
      context.pop();
      messenger.showSnackBar(SnackBar(content: Text(text)));
    } on InvalidTransactionException catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, error.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, 'Не удалось сохранить операцию');
    }
  }

  Future<void> _delete() async {
    final transaction = _existing;
    if (transaction == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Удалить операцию?'),
          content: const Text('Запись пропадёт из месяца. Её можно вернуть сразу после удаления.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Отмена'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Удалить'),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;

    setState(() => _saving = true);
    final repository = ref.read(transactionRepositoryProvider);
    final storage = ref.read(photoStorageProvider);
    try {
      await repository.delete(transaction.id);
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      final photo = transaction.receiptPhotoPath;
      context.pop();
      showDeletedTransactionMessage(
        context: messenger.context,
        repository: repository,
        transaction: transaction,
        onForget: photo == null ? null : () => storage.delete(photo),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, 'Не удалось удалить операцию');
    }
  }

  Future<void> _pickPhoto() async {
    final choice = await showModalBottomSheet<_ReceiptChoice>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('Выбрать из галереи'),
                onTap: () => Navigator.pop(context, _ReceiptChoice.gallery),
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera_outlined),
                title: const Text('Сделать фото'),
                onTap: () => Navigator.pop(context, _ReceiptChoice.camera),
              ),
              if (_photoPath != null)
                ListTile(
                  leading: Icon(Icons.delete_outline, color: Theme.of(context).colorScheme.error),
                  title: const Text('Удалить фото'),
                  onTap: () => Navigator.pop(context, _ReceiptChoice.remove),
                ),
            ],
          ),
        );
      },
    );
    if (!mounted || choice == null) return;
    if (choice == _ReceiptChoice.remove) {
      await _replacePhoto(null);
      return;
    }
    try {
      final image = await ImagePicker().pickImage(
        source: choice == _ReceiptChoice.camera ? ImageSource.camera : ImageSource.gallery,
        maxWidth: 1920,
        imageQuality: 85,
      );
      if (image == null || !mounted) return;
      final stored = await ref.read(photoStorageProvider).save(image);
      await _replacePhoto(stored);
    } catch (_) {
      if (!mounted) return;
      showAppMessage(context, 'Не удалось открыть фото');
    }
  }

  Future<void> _replacePhoto(String? next) async {
    final previous = _photoPath;
    if (previous != null && previous != _persistedPhoto && previous != next) {
      await PhotoStorage().delete(previous);
    }
    if (!mounted) return;
    setState(() => _photoPath = next);
  }
}

enum _ReceiptChoice { gallery, camera, remove }
