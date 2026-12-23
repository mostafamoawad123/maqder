import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';
import 'app_icon.dart';
import 'chevron.dart';

/// A white rounded panel, the basic building block of every screen.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(15),
    this.radius = 18,
    this.color = AppColors.white,
    this.shadow = true,
    this.center = false,
  });

  final Widget child;
  final EdgeInsets padding;
  final double radius;
  final Color color;
  final bool shadow;
  final bool center;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: shadow
            ? const <BoxShadow>[
                BoxShadow(
                  color: Color(0x1225324B),
                  blurRadius: 16,
                  offset: Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: center ? Center(child: child) : child,
    );
  }
}

/// The small rounded square that holds a row's icon.
class RowIconChip extends StatelessWidget {
  const RowIconChip({super.key, required this.icon, this.size = 34});

  final AppIconName icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.blueSoft,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Center(child: AppIcon(icon, height: 18, color: AppColors.blue)),
    );
  }
}

/// One tappable row inside a list card.
class AppListRow extends StatelessWidget {
  const AppListRow({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.showChevron = true,
    this.highlighted = false,
    this.leadingSpace = false,
    this.trailing,
  });

  final AppIconName icon;
  final String label;
  final VoidCallback? onTap;
  final bool showChevron;
  final bool highlighted;
  final bool leadingSpace;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: highlighted
              ? AppColors.optionOnBackground
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: EdgeInsets.fromLTRB(leadingSpace ? 12 : 10, 13, 10, 13),
        child: Row(
          children: <Widget>[
            RowIconChip(icon: icon),
            const SizedBox(width: 11),
            Expanded(
              child: Text(
                label,
                style: cairo(size: 14, weight: FontWeight.w700),
              ),
            ),
            ?trailing,
            if (showChevron) ...<Widget>[
              const SizedBox(width: 4),
              const Chevron(size: 16, color: Color(0xFF93A3B8)),
            ],
          ],
        ),
      ),
    );
  }
}

/// A hairline divider between rows.
class RowDivider extends StatelessWidget {
  const RowDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: AppColors.divider);
  }
}

/// The blue pill used as a card heading.
class CardPill extends StatelessWidget {
  const CardPill({super.key, required this.text, this.fontSize = 16});

  final String text;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      decoration: BoxDecoration(
        color: AppColors.cardTitlePill,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: cairo(
          size: fontSize,
          weight: FontWeight.w900,
          color: AppColors.cardTitleInk,
        ),
      ),
    );
  }
}

/// The grey hint line under lists.
class AppHint extends StatelessWidget {
  const AppHint(
    this.text, {
    super.key,
    this.color = AppColors.muted,
    this.weight = FontWeight.w400,
  });

  final String text;
  final Color color;
  final FontWeight weight;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: cairo(size: 12.5, weight: weight, height: 20 / 12.5, color: color),
    );
  }
}
