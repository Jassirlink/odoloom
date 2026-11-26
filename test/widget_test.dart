import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:odoloom/core/localization/generated/app_localizations.dart';
import 'package:odoloom/core/theme/midnight_garage.dart';
import 'package:odoloom/features/dashboard/dashboard_screen.dart';
import 'package:odoloom/features/onboarding/onboarding_screen.dart';

Widget _host(
  Widget screen, {
  Brightness brightness = Brightness.dark,
  Locale? locale,
  double textScale = 1,
}) => MaterialApp(
  locale: locale,
  theme: GarageTheme.build(brightness),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (context, child) => MediaQuery(
    data: MediaQuery.of(context).copyWith(
      textScaler: TextScaler.linear(textScale),
      disableAnimations: true,
    ),
    child: child!,
  ),
  home: screen,
);

void main() {
  testWidgets('onboarding advances through all slides and completes', (
    tester,
  ) async {
    var completions = 0;
    await tester.pumpWidget(
      _host(
        OnboardingScreen(
          onComplete: () async {
            completions++;
          },
        ),
      ),
    );
    expect(find.text('Your garage, reimagined'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Know every mile'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Never miss a service'), findsOneWidget);
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(completions, 1);
  });

  testWidgets('onboarding can be skipped with Malayalam selected', (
    tester,
  ) async {
    var completed = false;
    await tester.pumpWidget(
      _host(
        OnboardingScreen(
          onComplete: () async {
            completed = true;
          },
        ),
        locale: const Locale('ml'),
        textScale: 1.5,
      ),
    );
    expect(find.text('നിങ്ങളുടെ ഗാരേജിന് പുതിയ രൂപം'), findsOneWidget);
    await tester.tap(find.text('ഒഴിവാക്കുക'));
    await tester.pumpAndSettle();
    expect(completed, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'dashboard empty state remains usable at large text size in both themes',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      for (final brightness in Brightness.values) {
        var added = false;
        await tester.pumpWidget(
          _host(
            GarageEmpty(
              onAdd: () {
                added = true;
              },
            ),
            brightness: brightness,
            textScale: 2,
          ),
        );
        await tester.pumpAndSettle();
        final add = find.text('Add a vehicle');
        await tester.ensureVisible(add);
        await tester.tap(add);
        expect(added, isTrue);
        expect(tester.takeException(), isNull);
      }
    },
  );
}
