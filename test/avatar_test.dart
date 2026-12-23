import 'package:flutter_test/flutter_test.dart';
import 'package:maqder/core/app_state.dart';
import 'package:maqder/screens/home_screen.dart';
import 'package:maqder/screens/profile_screen.dart';
import 'package:maqder/widgets/avatar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pump(WidgetTester tester, Widget screen) async {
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
        home: screen,
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  testWidgets('the home photo opens the change-photo screen', (
    WidgetTester tester,
  ) async {
    await _pump(tester, const HomeScreen());

    await tester.tap(find.byType(Avatar));
    await tester.pumpAndSettle();

    // The photo screen itself: the big picture, the pencil under it, and no
    // settings list in between.
    expect(find.byKey(const ValueKey<String>('photo-picture')), findsOneWidget);
    expect(find.byKey(const ValueKey<String>('photo-pencil')), findsOneWidget);
    expect(find.text('مصطفى معوض'), findsWidgets);
    expect(find.text('تعديل البيانات'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the profile photo opens the change-photo screen', (
    WidgetTester tester,
  ) async {
    await _pump(tester, const ProfileScreen());

    await tester.tap(find.byType(Avatar));
    await tester.pumpAndSettle();

    // The photo screen itself: the big picture, the pencil under it, and no
    // settings list in between.
    expect(find.byKey(const ValueKey<String>('photo-picture')), findsOneWidget);
    expect(find.byKey(const ValueKey<String>('photo-pencil')), findsOneWidget);
    expect(find.text('مصطفى معوض'), findsWidgets);
    expect(find.text('تعديل البيانات'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
