import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/domain/category_catalog.dart';
import 'package:family_budget/features/categories/domain/category_rules.dart';
import 'package:family_budget/features/categories/presentation/category_style.dart';
import 'package:family_budget/shared/widgets/app_message.dart';

class CategoryFormScreen extends ConsumerStatefulWidget {
  const CategoryFormScreen.create({super.key, required CashFlowType kind})
    : categoryId = null,
      initialKind = kind;

  const CategoryFormScreen.edit({super.key, required int id}) : categoryId = id, initialKind = null;

  final int? categoryId;
  final CashFlowType? initialKind;

  @override
  ConsumerState<CategoryFormScreen> createState() => _CategoryFormScreenState();
}

class _CategoryFormScreenState extends ConsumerState<CategoryFormScreen> {
  final _nameController = TextEditingController();

  late CashFlowType _kind = widget.initialKind ?? CashFlowType.expense;
  String _iconKey = categoryIconKeys.first;
  int _colorValue = categoryColorValues.first;
  Category? _existing;
  var _ready = false;
  var _missing = false;
  var _saving = false;
  String? _nameError;

  @override
  void initState() {
    super.initState();
    final id = widget.categoryId;
    if (id == null) {
      _ready = true;
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _load(id));
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _load(int id) async {
    final category = await ref.read(categoryRepositoryProvider).findById(id);
    if (!mounted) return;
    setState(() {
      if (category == null) {
        _missing = true;
      } else {
        _existing = category;
        _kind = category.kind;
        _iconKey = category.iconKey;
        _colorValue = category.colorValue;
        _nameController.text = category.name;
      }
      _ready = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.categoryId != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(_missing ? 'Категория' : (isEdit ? 'Редактирование' : 'Новая категория')),
        actions: [
          if (_existing != null && !_existing!.isDefault)
            IconButton(
              key: const Key('delete-category'),
              tooltip: 'Удалить',
              onPressed: _saving ? null : _delete,
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : _missing
          ? const Center(child: Text('Категория не найдена'))
          : _buildForm(context, isEdit),
    );
  }

  Widget _buildForm(BuildContext context, bool isEdit) {
    final scheme = Theme.of(context).colorScheme;
    final selectedColor = Color(_colorValue);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        if (isEdit)
          Text(_kind.title, style: Theme.of(context).textTheme.titleMedium)
        else
          SegmentedButton<CashFlowType>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: CashFlowType.expense, label: Text('Расход')),
              ButtonSegment(value: CashFlowType.income, label: Text('Доход')),
            ],
            selected: {_kind},
            onSelectionChanged: _saving ? null : (selection) => setState(() => _kind = selection.first),
          ),
        const SizedBox(height: 20),
        TextField(
          key: const Key('category-name-field'),
          controller: _nameController,
          autofocus: !isEdit,
          enabled: !_saving,
          textCapitalization: TextCapitalization.sentences,
          maxLength: categoryNameMaxLength,
          decoration: InputDecoration(labelText: 'Название', errorText: _nameError),
          onChanged: (_) {
            if (_nameError != null) setState(() => _nameError = null);
          },
          onSubmitted: (_) => _save(),
        ),
        const SizedBox(height: 12),
        Text('Иконка', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final key in categoryIconKeys)
              _Choice(
                key: Key('icon-$key'),
                selected: key == _iconKey,
                borderColor: selectedColor,
                onTap: _saving ? null : () => setState(() => _iconKey = key),
                child: Icon(categoryIcons[key] ?? Icons.more_horiz, color: selectedColor),
              ),
          ],
        ),
        const SizedBox(height: 20),
        Text('Цвет', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final color in categoryColorValues)
              _Choice(
                key: Key('color-$color'),
                selected: color == _colorValue,
                borderColor: scheme.onSurface,
                onTap: _saving ? null : () => setState(() => _colorValue = color),
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Color(color), shape: BoxShape.circle),
                  child: const SizedBox(width: 22, height: 22),
                ),
              ),
          ],
        ),
        const SizedBox(height: 24),
        FilledButton(
          key: const Key('save-category'),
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
    final rawName = _nameController.text;
    if (rawName.trim().isEmpty) {
      setState(() => _nameError = 'Введите название');
      return;
    }
    setState(() => _saving = true);
    final repository = ref.read(categoryRepositoryProvider);
    final isNew = _existing == null;
    try {
      if (isNew) {
        await repository.add(
          CategoryDraft(name: rawName, kind: _kind, colorValue: _colorValue, iconKey: _iconKey),
        );
      } else {
        await repository.update(
          Category(
            id: _existing!.id,
            name: rawName,
            kind: _existing!.kind,
            colorValue: _colorValue,
            iconKey: _iconKey,
            isDefault: _existing!.isDefault,
            sortOrder: _existing!.sortOrder,
          ),
        );
      }
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      context.pop();
      messenger.showSnackBar(
        SnackBar(content: Text(isNew ? 'Категория добавлена' : 'Категория обновлена')),
      );
    } on InvalidCategoryException catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, error.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, 'Не удалось сохранить категорию');
    }
  }

  Future<void> _delete() async {
    final category = _existing;
    if (category == null || category.isDefault) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Удалить категорию?'),
          content: const Text('Свою категорию можно удалить, пока в ней нет операций.'),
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
      await ref.read(categoryRepositoryProvider).delete(category.id);
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      context.pop();
      messenger.showSnackBar(const SnackBar(content: Text('Категория удалена')));
    } on InvalidCategoryException catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, error.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppMessage(context, 'Не удалось удалить категорию');
    }
  }
}

class _Choice extends StatelessWidget {
  const _Choice({
    super.key,
    required this.selected,
    required this.borderColor,
    required this.onTap,
    required this.child,
  });

  final bool selected;
  final Color borderColor;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: selected ? borderColor : Colors.transparent, width: 2),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(width: 44, height: 44, child: Center(child: child)),
      ),
    );
  }
}
