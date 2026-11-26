import 'package:exam_clock/data/repositories/active_session_repository_impl.dart';
import 'package:exam_clock/domain/models/active_exam_session.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('saves, loads, and clears an active exam session snapshot', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final repository = ActiveSessionRepositoryImpl(prefs);

    final initial = await repository.getActiveSession();
    initial.fold(
      (_) => fail('Expected null active session'),
      (session) => expect(session, isNull),
    );

    final snapshot = ActiveExamSession(
      presetId: 'official_tyt',
      isPaused: false,
      sessionStartedAt: DateTime(2026, 6, 15, 14),
      runningSince: DateTime(2026, 6, 15, 14, 5),
      accumulatedSeconds: 300,
      triggeredReminderIds: const ['r15'],
    );
    await repository.saveActiveSession(snapshot);

    final restored = await repository.getActiveSession();
    restored.fold(
      (_) => fail('Expected persisted active session'),
      (session) => expect(session, snapshot),
    );

    await repository.clearActiveSession();
    final cleared = await repository.getActiveSession();
    cleared.fold(
      (_) => fail('Expected cleared active session'),
      (session) => expect(session, isNull),
    );
  });
}
