import 'package:material_ui/material_ui.dart';

/// Colours of the design, taken from the app's stylesheet.
class AppColors {
  const AppColors._();

  static const Color screen = Color(0xFFE9F2FD);
  static const Color homeScreen = Color(0xFFE6F1FD);
  static const Color ink = Color(0xFF25324B);
  static const Color white = Color(0xFFFFFFFF);

  // Header and primary surfaces.
  static const Color headerTop = Color(0xFF2C7DF0);
  static const Color headerBottom = Color(0xFF3F97F8);
  static const Color navy = Color(0xFF14396F);
  static const Color launchNavy = Color(0xFF152A6D);
  static const Color launchBackground = Color(0xFFFBFAFF);
  static const Color authBackground = Color(0xFFF8F8FE);

  // Purple call to action.
  static const Color purple = Color(0xFF5B3EB0);
  static const Color purpleLight = Color(0xFF7B5CD6);
  static const Color purpleDeep = Color(0xFF663EC3);
  static const Color purpleBanner = Color(0xFF7B52D1);
  static const Color purpleBannerDark = Color(0xFF5B34A8);

  // Red call to action.
  static const Color danger = Color(0xFFD93B46);
  static const Color dangerLight = Color(0xFFF0605F);

  // Text.
  static const Color muted = Color(0xFF6B7A90);
  static const Color label = Color(0xFF445269);
  static const Color bodyText = Color(0xFF3F4A60);
  static const Color emptyText = Color(0xFF4A5F7D);
  static const Color profileEmail = Color(0xFF5B7396);

  // Blue accents.
  static const Color blue = Color(0xFF2E7BD6);
  static const Color blueSoft = Color(0xFFEEF4FD);
  static const Color bluePale = Color(0xFFF6F9FE);
  static const Color cardTitlePill = Color(0xFFD9E8FC);
  static const Color cardTitleInk = Color(0xFF1F3A63);
  static const Color checkBorder = Color(0xFFE4EEFB);
  static const Color checkInk = Color(0xFF1F2B45);

  // Greeting block on the home screen.
  static const Color greetBackground = Color(0xFFB4D9FB);
  static const Color greetInk = Color(0xFF10305C);

  // Navigation.
  static const Color navInactive = Color(0xFF7C8AA0);
  static const Color navActiveBackground = Color(0xFFF3EFFF);
  static const Color homeNavInactive = Color(0xFF2B3A6B);
  static const Color homeNavActive = Color(0xFF2F6FD6);
  static const Color divider = Color(0xFFEEF3FA);

  // Controls.
  static const Color boxBorder = Color(0xFFC7D6EA);
  static const Color boxOn = Color(0xFF43B97F);
  static const Color checkGreen = Color(0xFF35B978);
  static const Color success = Color(0xFF2F9E63);
  static const Color fieldBorder = Color(0xFFE2E6F2);
  static const Color fieldIcon = Color(0xFF7F8DAB);
  static const Color switchOff = Color(0xFFD7E2F2);
  static const Color switchHint = Color(0xFF6B7F9E);
  static const Color optionOnBackground = Color(0xFFF2ECFF);

  // Avatars.
  static const Color avatarBackground = Color(0xFFDFE9F8);
  static const Color avatarBackgroundSoft = Color(0xFFD8E8FB);
  static const Color avatarFace = Color(0xFF8FB0D8);

  // Points, levels, badges.
  static const Color star = Color(0xFFF5B51B);
  static const Color starEmpty = Color(0xFFD6DEEA);
  static const Color starBig = Color(0xFFF6A52A);
  static const Color levelPillBackground = Color(0xFFFDF0D5);
  static const Color levelPillInk = Color(0xFF8A6A2F);
  static const Color progressTrack = Color(0xFFE3EDFB);
  static const Color progressStart = Color(0xFFF9B64A);
  static const Color progressEnd = Color(0xFFF08A2C);
  static const Color pointsValue = Color(0xFF9AA4B6);

  // Notifications.
  static const Color noteUnread = Color(0xFFF2F7FF);
  static const Color unreadDot = Color(0xFFFF4D6D);

  // Activities.
  static const Color activitiesScreen = Color(0xFFE8F0FD);
  static const Color frameBorder = Color(0xFFC6DCF3);
  static const Color skyTop = Color(0xFF9FD0F7);
  static const Color skyBottom = Color(0xFFCFE8FB);
  static const Color grassTop = Color(0xFFA9DC8C);
  static const Color grassBottom = Color(0xFF8FCF6E);
  static const Color activityTitle = Color(0xFF1C2A45);
  static const Color activityHint = Color(0xFF3B5B8C);
  static const Color dailyBorder = Color(0xFFDDE6F6);
  static const Color dailyChevron = Color(0xFF8A9AB5);

  // Congratulations.
  static const Color congratsText = Color(0xFF2B2B3F);
  static const Color ribbonTop = Color(0xFFFFCF63);
  static const Color ribbonMiddle = Color(0xFFF8AE20);
  static const Color ribbonBottom = Color(0xFFEA9909);
  static const Color ribbonTail = Color(0xFFE08F0C);

  // Support and warnings.
  static const Color tipBackground = Color(0xFFEEF6FF);
  static const Color warnBackground = Color(0xFFFFF4E0);
  static const Color warnInk = Color(0xFF8A5A00);

  // About screen.
  static const Color aboutPanelTop = Color(0xFF7B52D1);
  static const Color aboutPanelBottom = Color(0xFF5B34A8);
  static const Color hillTop = Color(0xFFB6E39B);
  static const Color hillBottom = Color(0xFF8FCF6E);

  // Finish screen.
  static const Color finishTop = Color(0xFFF8FBFF);
  static const Color finishBottom = Color(0xFFE7F1FC);
}

/// Gradients of the design.
class AppGradients {
  const AppGradients._();

  static const LinearGradient header = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.headerTop, AppColors.headerBottom],
  );

  static const LinearGradient button = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.purpleLight, AppColors.purple],
  );

  static const LinearGradient danger = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.dangerLight, AppColors.danger],
  );

  static const LinearGradient pointsCard = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6C4FC4), Color(0xFF3F7FD6)],
  );

  static const LinearGradient progress = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [AppColors.progressStart, AppColors.progressEnd],
  );

  static const LinearGradient activityFrame = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.62, 0.62, 1.0],
    colors: [
      AppColors.skyTop,
      AppColors.skyBottom,
      AppColors.grassTop,
      AppColors.grassBottom,
    ],
  );

  static const LinearGradient ribbon = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.58, 1.0],
    colors: [
      AppColors.ribbonTop,
      AppColors.ribbonMiddle,
      AppColors.ribbonBottom,
    ],
  );

  static const LinearGradient congratsStars = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.46, 1.0],
    colors: [Color(0xFFFFE487), Color(0xFFFBC02D), Color(0xFFEE9A0D)],
  );

  static const LinearGradient congratsBackdrop = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.5, 1.0],
    colors: [Color(0xFFEFF7FF), Color(0xFFE2EEFD), Color(0xFFD2E4FA)],
  );

  static const RadialGradient aboutBackdrop = RadialGradient(
    center: Alignment(0, -0.2),
    radius: 0.95,
    colors: [
      Color(0xFFFFFFFF),
      Color(0xFFF4F9FF),
      Color(0xFFDCECFB),
      Color(0xFFCFE7F8),
    ],
    stops: [0.0, 0.44, 0.76, 1.0],
  );

  static const LinearGradient hill = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.hillTop, AppColors.hillBottom],
  );

  static const LinearGradient aboutPanel = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.aboutPanelTop, AppColors.aboutPanelBottom],
  );

  static const LinearGradient finish = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.finishTop, AppColors.finishBottom],
  );

  static const LinearGradient tileOthers = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF67888), Color(0xFFD34450)],
  );

  static const LinearGradient tileCommunication = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF75CD67), Color(0xFF25A34E)],
  );

  static const LinearGradient tileActivities = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFA171E8), Color(0xFF693DC2)],
  );

  static const LinearGradient tileDaily = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFDBB57), Color(0xFFF8872B)],
  );

  static const LinearGradient tileProfile = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF4799FC), Color(0xFF2E6FE0)],
  );

  static const LinearGradient tileRewards = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF36BCD4), Color(0xFF0F97B4)],
  );
}

/// The app's single font family, with the three weights shipped in assets.
const String appFontFamily = 'Cairo';

/// Builds a text style in the app's font.
TextStyle cairo({
  double size = 14,
  FontWeight weight = FontWeight.w700,
  Color color = AppColors.ink,
  double? height,
  double? letterSpacing,
}) {
  return TextStyle(
    fontFamily: appFontFamily,
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );
}
