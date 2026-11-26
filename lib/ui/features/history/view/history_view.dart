import 'dart:async';

import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/theme/app_spacing.dart';
import 'package:exam_clock/ui/core/utils/failure_message_mapper.dart';
import 'package:exam_clock/ui/features/history/view/widgets/session_history_card.dart';
import 'package:exam_clock/ui/features/history/viewmodel/history_cubit.dart';
import 'package:exam_clock/ui/features/history/viewmodel/history_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation widget for viewing and permanently deleting session history.
class HistoryView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return BlocListener<HistoryCubit, HistoryState>(
      listener: (context, state) {
        if (state is HistoryLoaded && state.actionFailure != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                FailureMessageMapper.map(state.actionFailure!, translations),
              ),
            ),
          );
        }
      },
      child: BlocBuilder<HistoryCubit, HistoryState>(
        builder: (context, state) {
          final hasRecords = state is HistoryLoaded && state.records.isNotEmpty;

          return Scaffold(
            appBar: AppBar(
              title: Text(translations.history.title),
              actions: [
                if (hasRecords)
                  IconButton(
                    onPressed: () => _confirmClearAll(context),
                    icon: const Icon(Icons.delete_sweep_outlined),
                    tooltip: translations.history.clearAllTooltip,
                  ),
              ],
            ),
            body: switch (state) {
              HistoryLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
              HistoryFailure(:final failure) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        FailureMessageMapper.map(failure, translations),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      FilledButton(
                        onPressed: () => unawaited(
                          context.read<HistoryCubit>().loadHistory(),
                        ),
                        child: Text(translations.common.retry),
                      ),
                    ],
                  ),
                ),
              ),
              HistoryLoaded(:final records) when records.isEmpty => Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.history,
                        size: 56,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        translations.history.emptyTitle,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        translations.history.emptySubtitle,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              HistoryLoaded(:final records) => ListView.builder(
                padding: const EdgeInsets.all(AppSpacing.md),
                itemCount: records.length,
                itemBuilder: (context, index) {
                  final record = records[index];
                  return SessionHistoryCard(
                    record: record,
                    onDelete: () => _confirmDelete(context, record.id),
                  );
                },
              ),
            },
          );
        },
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, int sessionId) async {
    final translations = Translations.of(context);
    final cubit = context.read<HistoryCubit>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(translations.history.deleteTitle),
        content: Text(translations.history.deleteMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(translations.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(translations.common.delete),
          ),
        ],
      ),
    );

    if (!context.mounted || confirmed != true) {
      return;
    }
    await cubit.deleteSession(sessionId);
  }

  Future<void> _confirmClearAll(BuildContext context) async {
    final translations = Translations.of(context);
    final cubit = context.read<HistoryCubit>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(translations.history.clearAllTitle),
        content: Text(translations.history.clearAllMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(translations.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(translations.common.clear),
          ),
        ],
      ),
    );

    if (!context.mounted || confirmed != true) {
      return;
    }
    await cubit.clearAll();
  }
}
