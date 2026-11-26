import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Simplified drawer row displaying only the preset name along with either an
/// Official badge or Edit/Delete actions for custom presets.
class PresetDrawerTile extends StatelessWidget {
  const new({
    required this.preset,
    required this.isSelected,
    required this.onTap,
    this.onEdit,
    this.onDelete,
    super.key,
  });

  final ExamPreset preset;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final theme = Theme.of(context);

    return ListTile(
      dense: true,
      selected: isSelected,
      selectedTileColor: theme.colorScheme.primaryContainer.withValues(
        alpha: 0.45,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      title: Text(
        preset.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      trailing: preset.isOfficial
          ? Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: theme.colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                translations.presets.officialBadge,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSecondaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (onEdit != null)
                  IconButton(
                    onPressed: onEdit,
                    icon: const Icon(Icons.edit_outlined, size: 20),
                    tooltip: translations.common.edit,
                    visualDensity: VisualDensity.compact,
                  ),
                if (onDelete != null)
                  IconButton(
                    onPressed: onDelete,
                    icon: Icon(
                      Icons.delete_outline,
                      size: 20,
                      color: theme.colorScheme.error,
                    ),
                    tooltip: translations.common.delete,
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
      onTap: onTap,
    );
  }
}
