import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sdk_base_example/app/app.dart';
import 'package:flutter_sdk_base_example/core/demo/demo_health_scenario.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'simulates 401, timeout and recovery from the UI without backend',
    (WidgetTester tester) async {
      await tester.pumpWidget(const ProviderScope(child: HostApp()));
      await tester.pumpAndSettle();

      final Finder scenario = find.byType(DropdownButton<DemoHealthScenario>);
      Future<void> select(String label) async {
        await tester.tap(scenario);
        await tester.pumpAndSettle();
        await tester.tap(find.text(label).last);
        await tester.pumpAndSettle();
      }

      await select('Unauthorized (401)');
      await tester.tap(find.text('Check health'));
      await tester.pumpAndSettle();
      expect(
        find.text('Simulated error: the API key was rejected.'),
        findsOneWidget,
      );
      expect(
        tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
        isNull,
      );

      await select('Timeout');
      await tester.tap(find.text('Check health'));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Simulated timeout. Try again or choose a different response.',
        ),
        findsOneWidget,
      );
      expect(
        tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
        isNotNull,
      );

      await select('Healthy (200)');
      await tester.tap(find.text('Check health'));
      await tester.pumpAndSettle();
      expect(find.text('Healthy'), findsOneWidget);
      expect(find.text('Status: ok'), findsOneWidget);
    },
  );

  testWidgets(
    'Vietnamese dark mode at 320dp and 200% text keeps the action reachable',
    (WidgetTester tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 568);
      tester.platformDispatcher.localesTestValue = const <Locale>[Locale('vi')];
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await tester.pumpWidget(const ProviderScope(child: HostApp()));
      await tester.pumpAndSettle();

      expect(find.text('Mô phỏng offline · Không gọi mạng'), findsOneWidget);
      final Finder action = find.widgetWithText(FilledButton, 'Kiểm tra SDK');
      await tester.ensureVisible(action);
      await tester.pumpAndSettle();
      expect(Theme.of(tester.element(action)).brightness, Brightness.dark);
      await tester.tap(action);
      await tester.pumpAndSettle();
      expect(find.text('Trạng thái: ok'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
