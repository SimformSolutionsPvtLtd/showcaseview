import 'package:cupertino_ui/cupertino_ui.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:showcaseview/showcaseview.dart';

const _themedTitle = TextStyle(fontSize: 33);

void main() {
  setUp(ShowcaseView.register);
  tearDown(() => ShowcaseView.get().unregister());

  Future<void> showShowcase(
    WidgetTester tester,
    GlobalKey key,
    Widget app,
  ) async {
    await tester.pumpWidget(app);
    ShowcaseView.get().startShowCase([key]);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> dismiss(WidgetTester tester) async {
    ShowcaseView.get().dismiss();
    await tester.pump(const Duration(seconds: 1));
  }

  double? titleSize(WidgetTester tester) =>
      tester.widget<Text>(find.text('Title')).style?.fontSize;

  Widget titled(GlobalKey key) => Showcase(
    key: key,
    title: 'Title',
    description: 'Description',
    disableMovingAnimation: true,
    child: const Text('Target'),
  );

  testWidgets('tooltip uses the material_ui theme of the app', (tester) async {
    final key = GlobalKey();
    await showShowcase(
      tester,
      key,
      MaterialApp(
        theme: ThemeData(textTheme: const TextTheme(titleLarge: _themedTitle)),
        home: Scaffold(body: Center(child: titled(key))),
      ),
    );

    expect(titleSize(tester), _themedTitle.fontSize);
    await dismiss(tester);
  });

  testWidgets('tooltip falls back to defaults in a legacy app', (tester) async {
    final key = GlobalKey();
    await showShowcase(
      tester,
      key,
      legacy.MaterialApp(
        theme: legacy.ThemeData(
          textTheme: const legacy.TextTheme(titleLarge: _themedTitle),
        ),
        home: legacy.Scaffold(body: Center(child: titled(key))),
      ),
    );

    expect(titleSize(tester), isNot(_themedTitle.fontSize));
    await dismiss(tester);
  });

  // The workaround documented in the 6.0.0 migration guide.
  testWidgets('legacy content works inside a legacy Material', (tester) async {
    final key = GlobalKey();
    var tapped = false;
    await showShowcase(
      tester,
      key,
      legacy.MaterialApp(
        home: legacy.Scaffold(
          body: Center(
            child: Showcase.withWidget(
              key: key,
              container: legacy.Material(
                type: legacy.MaterialType.transparency,
                child: legacy.InkWell(
                  onTap: () => tapped = true,
                  child: const Text('Content'),
                ),
              ),
              child: const Text('Target'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Content'));
    expect(tapped, isTrue);
    await dismiss(tester);
  });

  testWidgets('unwrapped legacy content throws', (tester) async {
    final key = GlobalKey();
    final errors = <String>[];
    final onError = FlutterError.onError;
    try {
      FlutterError.onError = (details) => errors.add('${details.exception}');
      await showShowcase(
        tester,
        key,
        legacy.MaterialApp(
          home: legacy.Scaffold(
            body: Center(
              child: Showcase.withWidget(
                key: key,
                container: legacy.InkWell(
                  onTap: () {},
                  child: const Text('Content'),
                ),
                child: const Text('Target'),
              ),
            ),
          ),
        ),
      );
    } finally {
      FlutterError.onError = onError;
    }

    expect(errors.first, contains('No Material widget found'));
    await dismiss(tester);
  });

  testWidgets('legacy content works in a migrated app with the bridge', (
    tester,
  ) async {
    final key = GlobalKey();
    await showShowcase(
      tester,
      key,
      MaterialApp(
        // ignore: deprecated_member_use
        builder: (_, child) => MaterialUiCompatibilityBridge(child: child!),
        home: Scaffold(
          body: Center(
            child: Showcase.withWidget(
              key: key,
              container: const legacy.Material(
                type: legacy.MaterialType.transparency,
                child: SizedBox(width: 200, child: legacy.TextField()),
              ),
              child: const Text('Target'),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.byType(legacy.TextField), findsOneWidget);
    await dismiss(tester);
  });

  testWidgets('action button uses the cupertino_ui theme', (tester) async {
    const primaryColor = Color(0xFF123456);
    final key = GlobalKey();
    await showShowcase(
      tester,
      key,
      CupertinoApp(
        theme: const CupertinoThemeData(primaryColor: primaryColor),
        home: Center(
          child: Showcase(
            key: key,
            description: 'Description',
            disableMovingAnimation: true,
            tooltipActions: const [
              TooltipActionButton(type: TooltipDefaultActionType.next),
            ],
            child: const Text('Target'),
          ),
        ),
      ),
    );

    final button = tester.widget<Container>(
      find
          .ancestor(of: find.text('Next'), matching: find.byType(Container))
          .first,
    );
    expect((button.decoration! as BoxDecoration).color, primaryColor);
    await dismiss(tester);
  });
}
