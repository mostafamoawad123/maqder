import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';
import 'app_icon.dart';
import 'chevron.dart';

/// The blue header with a back arrow, a centred title and an optional icon.
class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.title,
    required this.onBack,
    this.icon,
  });

  final String title;
  final VoidCallback onBack;
  final AppIconName? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppGradients.header,
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Color(0x382C7DF0),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      child: Row(
        textDirection: TextDirection.ltr,
        children: <Widget>[
          SizedBox(
            width: 32,
            height: 32,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onBack,
              child: Center(
                child: Transform.scale(
                  scaleX: -1,
                  child: Chevron(size: 18, color: AppColors.white),
                ),
              ),
            ),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: cairo(
                size: 17,
                weight: FontWeight.w900,
                color: AppColors.white,
              ),
            ),
          ),
          SizedBox(
            width: 32,
            height: 32,
            child: icon == null
                ? null
                : Opacity(
                    opacity: 0.92,
                    child: Center(
                      child: AppIcon(icon!, height: 18, color: AppColors.white),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// The light header used on the sign-in, sign-up and about screens.
class AppPlainTopBar extends StatelessWidget {
  const AppPlainTopBar({
    super.key,
    required this.title,
    required this.onBack,
    this.transparent = false,
  });

  final String title;
  final VoidCallback onBack;
  final bool transparent;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: transparent ? Colors.transparent : AppColors.authBackground,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Row(
        textDirection: TextDirection.ltr,
        children: <Widget>[
          SizedBox(
            width: 32,
            height: 32,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onBack,
              child: Center(
                child: Transform.scale(
                  scaleX: -1,
                  child: Chevron(size: 18, color: AppColors.navy),
                ),
              ),
            ),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: cairo(
                size: 19,
                weight: FontWeight.w900,
                color: AppColors.navy,
              ),
            ),
          ),
          const SizedBox(width: 24, height: 24),
        ],
      ),
    );
  }
}
