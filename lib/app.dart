import 'package:material_ui/material_ui.dart';

import 'core/app_state.dart';
import 'core/theme.dart';
import 'screens/home_screen.dart';
import 'screens/launch_screen.dart';

/// The app: Arabic, right to left, in the Cairo font.
class MaqderApp extends StatelessWidget {
  const MaqderApp({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      child: MaterialApp(
        title: 'معاً نقدر',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: appFontFamily,
          scaffoldBackgroundColor: AppColors.screen,
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.purple),
        ),
        builder: (BuildContext context, Widget? child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: child ?? const SizedBox.shrink(),
          );
        },
        home: state.progress.authed ? const HomeScreen() : const LaunchScreen(),
      ),
    );
  }
}
