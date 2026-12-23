import 'package:flutter_test/flutter_test.dart';
import 'package:maqder/core/app_state.dart';
import 'package:maqder/screens/activities_screen.dart';
import 'package:maqder/widgets/app_icon.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The empty spots drawn on the house.
Finder outlines() {
  return find.byWidgetPredicate(
    (Widget widget) => widget is PuzzlePieceShape && widget.outline,
  );
}

/// The pieces still waiting in the tray.
Finder trayPieces() {
  return find.descendant(
    of: find.byType(GestureDetector),
    matching: find.byWidgetPredicate(
      (Widget widget) => widget is PuzzlePieceShape && !widget.outline,
    ),
  );
}

Future<void> pumpPuzzle(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final AppState state = AppState();
  await state.load();
  state.signIn(name: 'مصطفى معوض', email: 'mostafa@example.com');
  tester.view.physicalSize = const Size(390, 844) * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    AppScope(
      state: state,
      child: MaterialApp(
        theme: ThemeData(fontFamily: 'Cairo'),
        builder: (BuildContext context, Widget? child) => Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        ),
        home: const ActivitiesScreen(),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 400));
}

/// Drags [piece] so that it ends up on [target] and lets go.
Future<void> dragPieceTo(
  WidgetTester tester,
  Finder piece,
  Offset target,
) async {
  final TestGesture gesture = await tester.startGesture(
    tester.getCenter(piece),
  );
  await tester.pump();
  await gesture.moveBy(const Offset(0, -24));
  await tester.pump();
  await gesture.moveTo(target);
  await tester.pump();
  await gesture.up();
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a tap does nothing', (WidgetTester tester) async {
    await pumpPuzzle(tester);
    expect(outlines(), findsNWidgets(5));

    await tester.tap(trayPieces().first);
    await tester.pumpAndSettle();

    expect(outlines(), findsNWidgets(5), reason: 'no piece may be placed');
    expect(find.text('أكملت الصورة'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a drop on another spot returns the piece', (
    WidgetTester tester,
  ) async {
    await pumpPuzzle(tester);
    final Offset home = tester.getCenter(trayPieces().first);

    // Drop the first piece on the second piece's spot.
    await dragPieceTo(
      tester,
      trayPieces().first,
      tester.getCenter(outlines().at(1)),
    );

    expect(
      outlines(),
      findsNWidgets(5),
      reason: 'the piece must not be placed',
    );
    expect(
      tester.getCenter(trayPieces().first),
      within(distance: 1, from: home),
      reason: 'the piece must spring back to the tray',
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('a drop on its own spot places the piece', (
    WidgetTester tester,
  ) async {
    await pumpPuzzle(tester);

    await dragPieceTo(
      tester,
      trayPieces().first,
      tester.getCenter(outlines().first),
    );

    expect(outlines(), findsNWidgets(4));
    expect(trayPieces(), findsNWidgets(4));
    expect(tester.takeException(), isNull);
  });

  testWidgets('placing all five finishes the picture', (
    WidgetTester tester,
  ) async {
    await pumpPuzzle(tester);

    for (int i = 0; i < 5; i++) {
      await dragPieceTo(
        tester,
        trayPieces().first,
        tester.getCenter(outlines().first),
      );
    }

    expect(outlines(), findsNothing);
    expect(trayPieces(), findsNothing);
    expect(find.text('أكملت الصورة'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
