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
      expect(settings.allowRemoteLogging, isFalse);
      expect(settings.alertFeedbackMode, AlertFeedbackMode.both);
    });

    const updated = AppSettings(
      alertFeedbackMode: AlertFeedbackMode.vibration,
      themePreference: AppThemePreference.dark,
      languagePreference: AppLanguagePreference.tr,
      keepScreenOn: false,
      doNotDisturbDuringSession: true,
      allowRemoteLogging: true,
    );
    await repository.saveSettings(updated);

    final reloaded = await repository.getSettings();
    reloaded.fold(
      (_) => fail('Expected persisted settings'),
      (settings) => expect(settings, updated),
    );
  });

  test('defaults allowRemoteLogging to false for legacy stored JSON', () async {
    SharedPreferences.setMockInitialValues({
      'app_settings_v1':
          '{"alertFeedbackMode":"both","themePreference":"system",'
          '"languagePreference":"system","keepScreenOn":true,'
          '"doNotDisturbDuringSession":false}',
    });
    final prefs = await SharedPreferences.getInstance();
    final repository = SettingsRepositoryImpl(prefs);

    final loaded = await repository.getSettings();
    loaded.fold(
      (_) => fail('Expected legacy settings to decode'),
      (settings) => expect(settings.allowRemoteLogging, isFalse),
    );
  });
}
