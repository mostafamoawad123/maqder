import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:maqder/core/app_state.dart';
import 'package:maqder/screens/photo_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A real 1x1 PNG, so the widget can decode it.
final Uint8List _picture = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
);

Future<AppState> _pump(
  WidgetTester tester, {
  Future<Uint8List?> Function()? pickPhoto,
}) async {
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
        home: PhotoScreen(pickPhoto: pickPhoto),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 400));
  return state;
}

void main() {
  testWidgets('the pencil opens the picker and the picture changes', (
    WidgetTester tester,
  ) async {
    bool asked = false;
    final AppState state = await _pump(
      tester,
      pickPhoto: () async {
        asked = true;
        return _picture;
      },
    );
    expect(state.avatarBytes, isNull);

    await tester.tap(find.byKey(const ValueKey<String>('photo-pencil')));
    await tester.pumpAndSettle();

    expect(asked, isTrue, reason: 'the pencil must open the picker');
    expect(state.avatarBytes, isNotNull);
    expect(state.avatarBytes!.length, _picture.length);
    expect(find.text('صورتك الشخصية اتغيرت.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the profile details are kept and the pencil sits on the photo', (
    WidgetTester tester,
  ) async {
    await _pump(tester, pickPhoto: () async => null);

    // Everything the profile page showed is still here, under the name.
    expect(find.text('مصطفى معوض'), findsWidgets);
    expect(find.text('mostafa@example.com'), findsOneWidget);
    expect(find.textContaining('المستوى الحالي'), findsOneWidget);
    expect(find.text('نقاطك'), findsOneWidget);
    expect(find.text('إنجازاتك'), findsOneWidget);

    // The pencil is a badge on the picture itself, not a button below it.
    final Rect photo = tester.getRect(
      find.byKey(const ValueKey<String>('photo-picture')),
    );
    final Rect pencil = tester.getRect(
      find.byKey(const ValueKey<String>('photo-pencil')),
    );
    expect(
      photo.contains(pencil.center),
      isTrue,
      reason: 'the pencil must sit on the photo',
    );
    expect(pencil.center.dy, lessThan(photo.bottom));

    // Tapping the badge changes the photo; it must not open the enlarged view.
    await tester.tap(find.byKey(const ValueKey<String>('photo-pencil')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('photo-viewer')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the picture enlarges and closing comes back', (
    WidgetTester tester,
  ) async {
    await _pump(tester, pickPhoto: () async => _picture);
    expect(find.byKey(const ValueKey<String>('photo-viewer')), findsNothing);

    await tester.tap(find.byKey(const ValueKey<String>('photo-picture')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('photo-viewer')), findsOneWidget);

    // Tapping the enlarged picture closes it.
    await tester.tap(find.byKey(const ValueKey<String>('photo-viewer')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey<String>('photo-viewer')), findsNothing);
    expect(find.text('تغيير الصورة الشخصية'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
