import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/assets.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../data/content.dart';
import '../models/app_note.dart';
import '../models/app_progress.dart';
import '../widgets/app_image.dart';
import '../widgets/app_icon.dart';
import '../widgets/avatar.dart';
import '../widgets/bottom_nav.dart';

/// The home screen: greeting, one row of encouragement and the six tiles.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static bool _reminderChecked = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeAddReminder());
  }

  /// Records the daily reminder once per day, when it is switched on.
  void _maybeAddReminder() {
    if (!mounted || _reminderChecked) {
      return;
    }
    _reminderChecked = true;
    final AppState state = AppScope.of(context);
    final AppProgress progress = state.progress;
    if (!progress.authed ||
        progress.done['daily'] == true ||
        !progress.notifyReminders ||
        state.hasReminderToday()) {
      return;
    }
    state.addNote(
      kind: AppNote.reminder,
      title: 'تذكير بموعد الأنشطة اليومية',
      body: 'لسه محتاج تخلص حياتي اليومية',
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);
    final EdgeInsets insets = MediaQuery.paddingOf(context);

    // Home is the bottom of the stack: one back press here leaves the app.
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (!didPop) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.homeScreen,
        body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final double w = constraints.maxWidth;
            final double safeH =
                constraints.maxHeight - insets.top - insets.bottom;
            final double headerH = 0.166 * safeH;
            final double navH = 74 + insets.bottom;

            return Stack(
              children: <Widget>[
                Positioned.fill(child: ColoredBox(color: AppColors.homeScreen)),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: insets.top + headerH,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(gradient: AppGradients.header),
                  ),
                ),
                Positioned(
                  left: 0.033 * w,
                  top: insets.top,
                  width: 0.25 * w,
                  height: headerH,
                  child: Center(
                    child: GestureDetector(
                      onTap: () => openRoute(context, Routes.settingsPhoto),
                      child: Avatar(
                        size: 0.25 * w,
                        photo: state.avatarBytes,
                        background: AppColors.white,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: insets.top,
                  left: 0,
                  right: 0,
                  height: headerH,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 78),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            'مرحبا',
                            style: cairo(
                              size: 0.048 * w,
                              weight: FontWeight.w700,
                              height: 1.1,
                              color: AppColors.white,
                            ),
                          ),
                          Text(
                            state.progress.displayName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: cairo(
                              size: (0.052 * w).clamp(15.0, 26.0).toDouble(),
                              weight: FontWeight.w900,
                              height: 1.1,
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0.077 * w,
                  top: insets.top,
                  width: 0.12 * w,
                  height: headerH,
                  child: Center(
                    child: GestureDetector(
                      onTap: () => openRoute(context, Routes.settings),
                      child: Container(
                        width: 0.12 * w,
                        height: 0.12 * w,
                        decoration: const BoxDecoration(
                          color: Color(0x24FFFFFF),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: AppIcon(
                            AppIconName.gear,
                            height: 0.084 * w,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: insets.top + 0.162 * safeH,
                  left: 0.025 * w,
                  right: 0.025 * w,
                  height: 0.165 * safeH,
                  child: Container(
                    padding: EdgeInsets.only(right: 0.06 * w, left: 0.03 * w),
                    decoration: BoxDecoration(
                      color: AppColors.greetBackground,
                      borderRadius: BorderRadius.circular(0.027 * w),
                    ),
                    child: Row(
                      children: <Widget>[
                        AppImage(AppAssets.sunHappy, width: 0.294 * w),
                        SizedBox(width: 0.04 * w),
                        Flexible(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: 0.5 * w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    'أنت مميز وقادر',
                                    maxLines: 1,
                                    style: cairo(
                                      size: 0.058 * w,
                                      weight: FontWeight.w900,
                                      height: 1.55,
                                      color: AppColors.greetInk,
                                    ),
                                  ),
                                ),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    'على تحقيق الكثير',
                                    maxLines: 1,
                                    style: cairo(
                                      size: 0.058 * w,
                                      weight: FontWeight.w900,
                                      height: 1.55,
                                      color: AppColors.greetInk,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: insets.top + 0.355 * safeH,
                  left: 0.041 * w,
                  right: 0.041 * w,
                  bottom: navH,
                  child: Column(
                    children: <Widget>[
                      for (int row = 0; row < 3; row++) ...<Widget>[
                        if (row > 0) SizedBox(height: 0.0184 * safeH),
                        Expanded(
                          child: Row(
                            children: <Widget>[
                              Expanded(
                                child: _Tile(
                                  card: homeCards[row * 2],
                                  width: w,
                                  safeHeight: safeH,
                                ),
                              ),
                              SizedBox(width: 0.04 * w),
                              Expanded(
                                child: _Tile(
                                  card: homeCards[row * 2 + 1],
                                  width: w,
                                  safeHeight: safeH,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: insets.bottom),
                    child: AppBottomNav(
                      active: NavTab.home,
                      homeStyle: true,
                      unread: state.unreadCount,
                      onSelect: (NavTab tab) => selectTab(context, tab),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// One of the six coloured tiles.
class _Tile extends StatelessWidget {
  const _Tile({
    required this.card,
    required this.width,
    required this.safeHeight,
  });

  final HomeCard card;
  final double width;
  final double safeHeight;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => openRoute(context, card.route),
      child: Container(
        decoration: BoxDecoration(
          gradient: card.gradient,
          borderRadius: BorderRadius.circular(0.046 * width),
        ),
        padding: EdgeInsets.only(top: 0.021 * safeHeight),
        child: Column(
          children: <Widget>[
            SizedBox(
              height: 0.07 * safeHeight,
              child: Center(
                child: AppIcon(
                  card.icon,
                  height: 0.07 * safeHeight,
                  color: AppColors.white,
                ),
              ),
            ),
            SizedBox(height: 0.0045 * safeHeight),
            Flexible(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.05 * width * 0.5),
                child: Text(
                  card.lines.join('\n'),
                  textAlign: TextAlign.center,
                  maxLines: card.lines.length,
                  style: cairo(
                    size: 0.052 * width,
                    weight: FontWeight.w900,
                    height: 1.6,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
