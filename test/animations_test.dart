import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motion_lab/demos/animated_list_demo.dart';
import 'package:motion_lab/demos/custom_demo.dart';
import 'package:motion_lab/demos/explicit_demo.dart';
import 'package:motion_lab/demos/hero_demo.dart';
import 'package:motion_lab/demos/implicit_demo.dart';
import 'package:motion_lab/demos/shopping_list_demo.dart';
import 'package:motion_lab/demos/staggered_demo.dart';
import 'package:motion_lab/demos/tween_demo.dart';
import 'package:motion_lab/widgets/ring_painter.dart';
import 'package:motion_lab/widgets/wave_painter.dart';

void main() {
  group('implicit and tween', () {
    testWidgets('box grows between 100 and 220, then ends at 220', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: ImplicitDemo()));
      expect(tester.getSize(find.byKey(const Key('box'))).width, 100);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final mid = tester.getSize(find.byKey(const Key('box'))).width;
      expect(mid, greaterThan(100));
      expect(mid, lessThan(220));

      await tester.pumpAndSettle();
      expect(tester.getSize(find.byKey(const Key('box'))).width, 220);
    });

    testWidgets('AnimatedOpacity reaches opacity 1.0', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: ImplicitDemo()));
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      final fade = tester.widget<FadeTransition>(
        find
            .descendant(
              of: find.byType(AnimatedOpacity),
              matching: find.byType(FadeTransition),
            )
            .first,
      );
      expect(fade.opacity.value, 1.0);
    });

    testWidgets('tween moves the logo 160 px from start to end', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: TweenDemo()));
      final start = tester.getCenter(find.byType(FlutterLogo)).dx;

      await tester.tap(find.text('Go'));
      await tester.pumpAndSettle();
      final end = tester.getCenter(find.byType(FlutterLogo)).dx;

      expect(end - start, closeTo(160, 0.5));
    });
  });

  group('explicit and staggered', () {
    testWidgets('after 1 s of a 2 s controller the text shows 50 %', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: ExplicitDemo()));
      await tester.tap(find.text('Forward'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('50 %'), findsOneWidget);
    });

    testWidgets('staggered box ends 200 wide', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: StaggeredDemo()));
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      expect(tester.getSize(find.byKey(const Key('stagger-box'))).width, 200);
    });
  });

  group('hero and lists', () {
    testWidgets('item 4 appears, then its delete button removes it', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: AnimatedListDemo()));
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('Item 4', skipOffstage: false), findsOneWidget);
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.widgetWithText(Card, 'Item 4'),
          matching: find.byIcon(Icons.delete),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Item 4'), findsNothing);
    });

    testWidgets('tapping the first box opens the detail page', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: HeroDemo()));
      await tester.tap(find.byKey(const ValueKey('tile-0')));
      await tester.pumpAndSettle();
      expect(find.text('box-0'), findsOneWidget);
    });

    testWidgets('shopping list adds one item and clears all', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: ShoppingListDemo()));
      expect(find.text('3 items'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Eggs, 12');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      expect(find.text('Eggs'), findsOneWidget);
      expect(find.text('4 items'), findsOneWidget);

      await tester.tap(find.text('Clear all'));
      await tester.pumpAndSettle();
      expect(find.text('0 items'), findsOneWidget);
    });
  });

  group('custom', () {
    test('RingPainter repaints only when the progress changes', () {
      expect(RingPainter(0.5).shouldRepaint(RingPainter(0.5)), isFalse);
      expect(RingPainter(0.5).shouldRepaint(RingPainter(0.75)), isTrue);
    });

    testWidgets('CustomDemo runs one second and paints a WavePainter', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: CustomDemo()));
      await tester.pump(const Duration(seconds: 1));

      expect(
        find.byWidgetPredicate(
          (w) => w is CustomPaint && w.painter is WavePainter,
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox());
    });
  });
}
