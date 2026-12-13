# Mock Exam Clock

A distraction-free analog exam wall clock designed to simulate real exam hall timing during mock exams.

<a href="https://play.google.com/store/apps/details?id=dev.femrek.exam_clock">
  <img alt="Get it on Google Play" src="https://play.google.com/intl/en_us/badges/static/images/badges/en_badge_web_generic.png" height="80" />
</a>

## Features

- **Analog Exam Clock:** Simulates real exam start and end times on a clean wall clock, with tap-to-hide controls for a distraction-free view.
- **Predefined & Custom Presets:** Ready-to-use presets (TYT, AYT, YDT, YDS, KPSS, ALES, DGS) plus the ability to create, edit, and duplicate custom exam schedules.
- **Reminders & Alerts:** Configurable countdown reminders before the exam ends with sound, vibration, both, or silent feedback.
- **Session History:** Tracks completed and early-stopped sessions along with planned windows and elapsed times.
- **Focus & Customization:** Keep-screen-on support, automatic Do Not Disturb during active sessions (Android), light/dark/system themes, and English & Turkish localization.

## Build from Source

Requires the [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart `^3.14.0`).

```bash
git clone https://github.com/femrek/mock_exam_clock.git
cd mock_exam_clock
flutter pub get
```

If you modify models, routes, DI, environment config, or translations, regenerate the generated files:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Run on a connected device/emulator or build a release APK:

```bash
flutter run
# or
flutter build apk --release
```

---

<sub>Google Play and the Google Play logo are trademarks of Google LLC.</sub>
