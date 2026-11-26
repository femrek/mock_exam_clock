import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/theme/app_theme.dart';
import 'package:exam_clock/ui/features/clock/view/widgets/osym_analog_clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('renders OsymAnalogClock with semantic time label and no icons', (
    tester,
  ) async {
    await LocaleSettings.setLocale(AppLocale.en);

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: Center(
              child: OsymAnalogClock(time: DateTime(2026, 6, 15, 10, 15)),
            ),
          ),
        ),
      ),
    );

    expect(find.byType(OsymAnalogClock), findsOneWidget);
    expect(find.byType(Icon), findsNothing);
    expect(find.byType(Image), findsNothing);
    expect(
      find.bySemanticsLabel('Analog exam clock showing 10:15'),
      findsOneWidget,
    );
  });
}
