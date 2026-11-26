import 'package:exam_clock/domain/use_cases/history/clear_session_history_use_case.dart';
import 'package:exam_clock/domain/use_cases/history/delete_session_history_use_case.dart';
import 'package:exam_clock/domain/use_cases/history/get_session_history_use_case.dart';
import 'package:exam_clock/ui/features/history/viewmodel/history_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:injectable/injectable.dart';

/// State controller for viewing and permanently deleting exam session history.
@injectable
class HistoryCubit extends Cubit<HistoryState> with LoggerMixin<HistoryCubit> {
  new(
    this._getSessionHistoryUseCase,
    this._deleteSessionHistoryUseCase,
    this._clearSessionHistoryUseCase,
  ) : super(const HistoryState.loading());

  final GetSessionHistoryUseCase _getSessionHistoryUseCase;
  final DeleteSessionHistoryUseCase _deleteSessionHistoryUseCase;
  final ClearSessionHistoryUseCase _clearSessionHistoryUseCase;

  /// Loads all recorded exam sessions ordered newest first.
  Future<void> loadHistory() async {
    log.info('Loading exam session history');
    final result = await _getSessionHistoryUseCase();
    result.fold((failure) {
      log.warning('Failed to load session history: ${failure.message}');
      emit(HistoryState.failure(failure));
    }, (records) => emit(HistoryState.loaded(records: records)));
  }

  /// Permanently deletes a single session record by [sessionId].
  Future<void> deleteSession(int sessionId) async {
    log.info('Deleting session history record #$sessionId');
    final result = await _deleteSessionHistoryUseCase(sessionId);
    await result.fold((failure) async {
      final current = state;
      if (current is HistoryLoaded) {
        emit(current.copyWith(actionFailure: failure));
      }
    }, (_) => loadHistory());
  }

  /// Permanently deletes all session history records.
  Future<void> clearAll() async {
    log.info('Clearing all session history records');
    final result = await _clearSessionHistoryUseCase();
    await result.fold((failure) async {
      final current = state;
      if (current is HistoryLoaded) {
        emit(current.copyWith(actionFailure: failure));
      }
    }, (_) => loadHistory());
  }
}
