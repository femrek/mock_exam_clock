import 'package:exam_clock/data/repositories/settings_repository_impl.dart';
import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('returns default settings when empty and persists updates', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final repository = SettingsRepositoryImpl(prefs);

    final initial = await repository.getSettings();
    expect(initial.isRight(), isTrue);
    initial.fold((_) => fail('Expected default settings'), (settings) {
      expect(settings.doNotDisturbDuringSession, isFalse);
      expect(settings.keepScreenOn, isTrue);
      expect(settings.alertFeedbackMode, AlertFeedbackMode.both);
    });

    const updated = AppSettings(
      alertFeedbackMode: AlertFeedbackMode.vibration,
      themePreference: AppThemePreference.dark,
      languagePreference: AppLanguagePreference.tr,
      keepScreenOn: false,
      doNotDisturbDuringSession: true,
    );
    await repository.saveSettings(updated);

    final reloaded = await repository.getSettings();
    reloaded.fold(
      (_) => fail('Expected persisted settings'),
      (settings) => expect(settings, updated),
    );
  });
}
