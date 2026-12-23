import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';
import 'app_icon.dart';

/// Which tab of the bottom bar is highlighted.
enum NavTab { home, notifications, more }

/// The bottom bar with the three destinations.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.active,
    required this.onSelect,
    this.unread = 0,
    this.homeStyle = false,
  });

  final NavTab active;
  final ValueChanged<NavTab> onSelect;
  final int unread;

  /// The home screen draws the bar slightly differently from the other pages.
  final bool homeStyle;

  @override
  Widget build(BuildContext context) {
    final Color inactive = homeStyle
        ? AppColors.homeNavInactive
        : AppColors.navInactive;
    final Color activeColor = homeStyle
        ? AppColors.homeNavActive
        : AppColors.purple;

    Widget item(NavTab tab, AppIconName icon, String label) {
      final bool on = tab == active;
      final Widget column = Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              AppIcon(
                icon,
                height: homeStyle ? 34 : 19,
                color: on ? activeColor : inactive,
              ),
              if (tab == NavTab.notifications && unread > 0)
                Positioned(
                  top: -1,
                  left: 2,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.unreadDot,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: cairo(
              size: homeStyle ? 16 : 11,
              weight: FontWeight.w800,
              height: homeStyle ? 1.1 : null,
              color: on ? activeColor : inactive,
            ),
          ),
        ],
      );

      return Expanded(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onSelect(tab),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: homeStyle ? 2 : 4),
            decoration: homeStyle || !on
                ? null
                : BoxDecoration(
                    color: AppColors.navActiveBackground,
                    borderRadius: BorderRadius.circular(12),
                  ),
            child: column,
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: homeStyle
            ? null
            : const Border(top: BorderSide(color: Color(0xFFE7EEF9))),
        borderRadius: homeStyle
            ? BorderRadius.vertical(top: Radius.circular(9))
            : null,
        boxShadow: homeStyle
            ? const <BoxShadow>[
                BoxShadow(
                  color: Color(0x0F152A6D),
                  blurRadius: 10,
                  offset: Offset(0, -2),
                ),
              ]
            : null,
      ),
      padding: homeStyle
          ? const EdgeInsets.fromLTRB(8, 9, 8, 10)
          : const EdgeInsets.fromLTRB(8, 8, 8, 10),
      child: Row(
        children: <Widget>[
          item(NavTab.home, AppIconName.home, 'الرئيسية'),
          const SizedBox(width: 4),
          item(NavTab.notifications, AppIconName.dotCircle, 'الإشعارات'),
          const SizedBox(width: 4),
          item(NavTab.more, AppIconName.minusCircle, 'المزيد'),
        ],
      ),
    );
  }
}
