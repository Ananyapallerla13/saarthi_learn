import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saarthi_learn/main.dart';
import 'package:saarthi_learn/routes/route_paths.dart';
import 'package:saarthi_learn/state/app_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Saarthi app starts at language selection', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appState = AppState();
    await appState.load();

    await tester.pumpWidget(SaarthiLearnApp(appState: appState));
    await tester.pumpAndSettle();

    expect(find.text('Language Selection'), findsOneWidget);
  });

  for (final size in <Size>[
    const Size(360, 800),
    const Size(390, 844),
    const Size(430, 932),
    const Size(768, 1024),
    const Size(820, 1180),
    const Size(1366, 768),
    const Size(1440, 900),
  ]) {
    testWidgets('renders at ${size.width}x${size.height}', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      SharedPreferences.setMockInitialValues({});
      final appState = AppState();
      await appState.load();

      await tester.pumpWidget(SaarthiLearnApp(appState: appState));
      await tester.pumpAndSettle();

      expect(find.text('Language Selection'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final size in <Size>[const Size(360, 800), const Size(1366, 768)]) {
    testWidgets(
      'language card tap target works at ${size.width}x${size.height}',
      (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        SharedPreferences.setMockInitialValues({});
        final appState = AppState();
        await appState.load();

        await tester.pumpWidget(SaarthiLearnApp(appState: appState));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Tamil'));
        await tester.tap(find.text('Tamil'));
        await tester.pumpAndSettle();

        expect(appState.selectedLanguage, 'Tamil');
        expect(tester.takeException(), isNull);
      },
    );
  }

  for (final size in <Size>[const Size(390, 844), const Size(1440, 900)]) {
    testWidgets('bottom navigation works at ${size.width}x${size.height}', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      SharedPreferences.setMockInitialValues({
        'onboarding_completed': true,
        'trusted_helper_setup_completed': true,
      });
      final appState = AppState();
      await appState.load();

      await tester.pumpWidget(SaarthiLearnApp(appState: appState));
      await tester.pumpAndSettle();

      expect(find.text('Saarthi Learn'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Learn').last);
      await tester.pumpAndSettle();

      expect(find.text('Search lessons...'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('main responsive routes render on desktop', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    SharedPreferences.setMockInitialValues({
      'onboarding_completed': true,
      'trusted_helper_setup_completed': true,
    });
    final appState = AppState();
    await appState.load();

    await tester.pumpWidget(SaarthiLearnApp(appState: appState));
    await tester.pumpAndSettle();

    expect(find.text('Saarthi Learn'), findsOneWidget);
    expect(tester.takeException(), isNull);

    final navigator = tester.state<NavigatorState>(find.byType(Navigator));

    navigator.pushReplacementNamed(RoutePaths.learn);
    await tester.pumpAndSettle();
    expect(find.text('Learn'), findsWidgets);
    expect(find.text('Search lessons...'), findsOneWidget);
    expect(tester.takeException(), isNull);

    navigator.pushReplacementNamed(RoutePaths.practiceOverview);
    await tester.pumpAndSettle();
    expect(find.text('Practice'), findsWidgets);
    expect(find.text('Hone your skills in a safe space.'), findsOneWidget);
    expect(tester.takeException(), isNull);

    navigator.pushReplacementNamed(RoutePaths.help);
    await tester.pumpAndSettle();
    expect(find.text('Help'), findsWidgets);
    expect(find.text('Search or ask by voice'), findsOneWidget);
    expect(tester.takeException(), isNull);

    navigator.pushReplacementNamed(RoutePaths.profile);
    await tester.pumpAndSettle();
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Learning Progress'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
