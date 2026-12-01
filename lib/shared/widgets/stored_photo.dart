import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/shared/media/photo_storage.dart';

class StoredPhoto extends ConsumerWidget {
  const StoredPhoto({super.key, required this.relativePath, this.icon = Icons.receipt_long_outlined});

  final String? relativePath;
  final IconData icon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    if (relativePath == null || relativePath!.isEmpty) {
      return _placeholder(scheme);
    }

    final file = ref.watch(storedFileProvider(relativePath!));
    return file.when(
      data: (image) {
        if (image == null) return _placeholder(scheme);
        return Image.file(image, fit: BoxFit.cover, width: double.infinity, height: double.infinity);
      },
      loading: () => _placeholder(scheme),
      error: (_, _) => _placeholder(scheme),
    );
  }

  Widget _placeholder(ColorScheme scheme) {
    return ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Center(child: Icon(icon, size: 42, color: scheme.onSurfaceVariant)),
    );
  }
}

class ReceiptThumb extends ConsumerWidget {
  const ReceiptThumb({super.key, required this.relativePath});

  final String relativePath;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final file = ref.watch(storedFileProvider(relativePath));
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: 40,
        height: 40,
        child: file.when(
          data: (image) {
            if (image == null) return _mark(scheme);
            return Image.file(image, fit: BoxFit.cover);
          },
          loading: () => _mark(scheme),
          error: (_, _) => _mark(scheme),
        ),
      ),
    );
  }

  Widget _mark(ColorScheme scheme) {
    return ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Icon(Icons.receipt_long_outlined, size: 18, color: scheme.onSurfaceVariant),
    );
  }
}
