import 'package:bloc_test/bloc_test.dart';
import 'package:exam_clock/domain/models/exam_session_record.dart';
import 'package:exam_clock/domain/models/exam_time.dart';
import 'package:exam_clock/domain/use_cases/history/clear_session_history_use_case.dart';
import 'package:exam_clock/domain/use_cases/history/delete_session_history_use_case.dart';
import 'package:exam_clock/domain/use_cases/history/get_session_history_use_case.dart';
import 'package:exam_clock/ui/features/history/viewmodel/history_cubit.dart';
import 'package:exam_clock/ui/features/history/viewmodel/history_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetSessionHistoryUseCase extends Mock
    implements GetSessionHistoryUseCase;

class _MockDeleteSessionHistoryUseCase extends Mock
    implements DeleteSessionHistoryUseCase;

class _MockClearSessionHistoryUseCase extends Mock
    implements ClearSessionHistoryUseCase;

void main() {
  late _MockGetSessionHistoryUseCase getHistory;
  late _MockDeleteSessionHistoryUseCase deleteSession;
  late _MockClearSessionHistoryUseCase clearHistory;

  final sampleRecord = ExamSessionRecord(
    id: 1,
    presetId: 'official_tyt',
    presetName: 'TYT',
    plannedStartTime: const ExamTime(hour: 10, minute: 15),
    plannedEndTime: const ExamTime(hour: 13, minute: 0),
    startedAt: DateTime(2026, 6, 15, 10, 15),
    endedAt: DateTime(2026, 6, 15, 13),
    actualElapsed: const Duration(hours: 2, minutes: 45),
    status: ExamSessionStatus.completed,
  );

  setUp(() {
    getHistory = _MockGetSessionHistoryUseCase();
    deleteSession = _MockDeleteSessionHistoryUseCase();
    clearHistory = _MockClearSessionHistoryUseCase();
  });

  blocTest<HistoryCubit, HistoryState>(
    'loads and permanently deletes a session record',
    build: () {
      var callCount = 0;
      when(() => getHistory()).thenAnswer((_) async {
        callCount++;
        return Right(callCount == 1 ? [sampleRecord] : const []);
      });
      when(() => deleteSession(1)).thenAnswer((_) async => const Right(unit));
      return HistoryCubit(getHistory, deleteSession, clearHistory);
    },
    act: (cubit) async {
      await cubit.loadHistory();
      await cubit.deleteSession(1);
    },
    expect: () => [
      HistoryState.loaded(records: [sampleRecord]),
      const HistoryState.loaded(records: []),
    ],
    verify: (_) {
      verify(() => deleteSession(1)).called(1);
    },
  );
}
