import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maqder/core/app_state.dart';
import 'package:maqder/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Records the app-exit call the framework makes on the platform channel.
class _ExitRecorder {
  int exits = 0;

  Future<Object?> handle(MethodCall call) async {
    if (call.method == 'SystemNavigator.pop') {
      exits++;
    }
    return null;
  }
}

Future<AppState> _pumpApp(WidgetTester tester, _ExitRecorder recorder) async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final AppState state = AppState();
  await state.load();
  state.signIn(name: 'مصطفى معوض', email: 'mostafa@example.com');
  tester.view.physicalSize = const Size(390, 844) * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    recorder.handle,
  );
  addTearDown(() {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    );
  });

  await tester.pumpWidget(
    AppScope(
      state: state,
      child: MaterialApp(
        theme: ThemeData(fontFamily: 'Cairo'),
        builder: (BuildContext context, Widget? child) => Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        ),
        home: const HomeScreen(),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 400));
  return state;
}

/// Presses the system back button.
Future<void> _pressBack(WidgetTester tester) async {
  await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
    SystemChannels.navigation.name,
    SystemChannels.navigation.codec.encodeMethodCall(
      const MethodCall('popRoute'),
    ),
    (ByteData? data) {},
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('back on home leaves the app', (WidgetTester tester) async {
    final _ExitRecorder recorder = _ExitRecorder();
    await _pumpApp(tester, recorder);

    await _pressBack(tester);

    expect(recorder.exits, 1, reason: 'home must close the app');
    expect(tester.takeException(), isNull);
  });

  testWidgets('back pops one screen and then leaves the app', (
    WidgetTester tester,
  ) async {
    final _ExitRecorder recorder = _ExitRecorder();
    await _pumpApp(tester, recorder);

    // Open a screen from the home tiles.
    await tester.tap(find.text('حياتي\nاليومية'));
    await tester.pumpAndSettle();
    expect(find.text('ماذا أفعل في كل موقف؟'), findsOneWidget);

    // One press goes back to home, not out of the app.
    await _pressBack(tester);
    expect(recorder.exits, 0, reason: 'the first press must only pop');
    expect(find.text('أنت مميز وقادر'), findsOneWidget);

    // The next press leaves the app.
    await _pressBack(tester);
    expect(recorder.exits, 1);
    expect(tester.takeException(), isNull);
  });
}
