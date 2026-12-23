import 'package:material_ui/material_ui.dart';

import '../screens/about_screen.dart';
import '../screens/activities_screen.dart';
import '../screens/congrats_screen.dart';
import '../screens/daily_screen.dart';
import '../screens/difficulty_screen.dart';
import '../screens/finish_screen.dart';
import '../screens/home_screen.dart';
import '../screens/launch_screen.dart';
import '../screens/login_screen.dart';
import '../screens/more_screen.dart';
import '../screens/notification_settings_screen.dart';
import '../screens/notifications_screen.dart';
import '../screens/photo_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/rewards_screen.dart';
import '../screens/section_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/support_screen.dart';
import '../widgets/bottom_nav.dart';

/// Every destination of the app.
class Routes {
  const Routes._();

  static const String launch = '/';
  static const String about = '/about';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String communication = '/communication';
  static const String others = '/others';
  static const String daily = '/daily';
  static const String activities = '/activities';
  static const String congrats = '/congrats';
  static const String rewards = '/rewards';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String settingsNotifications = '/settings/notifications';
  static const String settingsDifficulty = '/settings/difficulty';
  static const String settingsPhoto = '/settings/photo';
  static const String notifications = '/notifications';
  static const String support = '/support';
  static const String more = '/more';
  static const String finish = '/finish';
}

/// Builds the screen for a route name.
Widget buildRoute(String route) {
  switch (route) {
    case Routes.about:
      return const AboutScreen();
    case Routes.login:
      return const LoginScreen();
    case Routes.signup:
      return const SignupScreen();
    case Routes.home:
      return const HomeScreen();
    case Routes.communication:
      return const SectionScreen(which: 'communication');
    case Routes.others:
      return const SectionScreen(which: 'others');
    case Routes.daily:
      return const DailyScreen();
    case Routes.activities:
      return const ActivitiesScreen();
    case Routes.congrats:
      return const CongratsScreen();
    case Routes.rewards:
      return const RewardsScreen();
    case Routes.profile:
      return const ProfileScreen();
    case Routes.settings:
      return const SettingsScreen();
    case Routes.settingsNotifications:
      return const NotificationSettingsScreen();
    case Routes.settingsDifficulty:
      return const DifficultyScreen();
    case Routes.settingsPhoto:
      return const PhotoScreen();
    case Routes.notifications:
      return const NotificationsScreen();
    case Routes.support:
      return const SupportScreen();
    case Routes.more:
      return const MoreScreen();
    case Routes.finish:
      return const FinishScreen();
    case Routes.launch:
    default:
      return const LaunchScreen();
  }
}

/// Pushes a route on top of the current screen.
void openRoute(BuildContext context, String route) {
  Navigator.of(context).push<void>(
    MaterialPageRoute<void>(
      settings: RouteSettings(name: route),
      builder: (BuildContext context) => buildRoute(route),
    ),
  );
}

/// Pops one screen, or opens [fallback] when there is nothing behind.
void goBack(BuildContext context, String fallback) {
  final NavigatorState navigator = Navigator.of(context);
  if (navigator.canPop()) {
    navigator.pop();
    return;
  }
  navigator.pushReplacement<void, void>(
    MaterialPageRoute<void>(
      settings: RouteSettings(name: fallback),
      builder: (BuildContext context) => buildRoute(fallback),
    ),
  );
}

/// Returns to the home screen, which is the bottom of the stack.
void goHome(BuildContext context) {
  Navigator.of(context).popUntil((Route<dynamic> route) => route.isFirst);
}

/// Leaves the app on the launch screen with the sign-in screen on top.
void signOut(BuildContext context) {
  final NavigatorState navigator = Navigator.of(context);
  navigator.pushAndRemoveUntil<void>(
    MaterialPageRoute<void>(
      settings: const RouteSettings(name: Routes.launch),
      builder: (BuildContext context) => const LaunchScreen(),
    ),
    (Route<dynamic> route) => false,
  );
  navigator.push<void>(
    MaterialPageRoute<void>(
      settings: const RouteSettings(name: Routes.login),
      builder: (BuildContext context) => const LoginScreen(),
    ),
  );
}

/// Handles a tap on the bottom bar.
void selectTab(BuildContext context, NavTab tab) {
  switch (tab) {
    case NavTab.home:
      goHome(context);
      break;
    case NavTab.notifications:
      if (_currentRoute(context) != Routes.notifications) {
        openRoute(context, Routes.notifications);
      }
      break;
    case NavTab.more:
      if (_currentRoute(context) != Routes.more) {
        openRoute(context, Routes.more);
      }
      break;
  }
}

String? _currentRoute(BuildContext context) {
  return ModalRoute.of(context)?.settings.name;
}
