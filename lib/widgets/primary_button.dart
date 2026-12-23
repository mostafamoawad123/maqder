import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';
import 'chevron.dart';

/// Which colour a [PrimaryButton] uses.
enum PrimaryButtonTone { purple, danger }

/// The main call-to-action button of the app.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    this.onTap,
    this.tone = PrimaryButtonTone.purple,
    this.chevron = false,
    this.chevronOnRight = false,
    this.gradient,
    this.height = 50,
    this.radius = 14,
    this.fontSize = 16,
  });

  final String label;
  final VoidCallback? onTap;
  final PrimaryButtonTone tone;

  /// Shows a chevron next to the label, pointing left.
  final bool chevron;

  /// Pins the chevron to the right edge, pointing right.
  final bool chevronOnRight;
  final Gradient? gradient;
  final double height;
  final double radius;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final Gradient usedGradient =
        gradient ??
        (tone == PrimaryButtonTone.danger
            ? AppGradients.danger
            : AppGradients.button);
    final Color shadow = tone == PrimaryButtonTone.danger
        ? const Color(0x3DD93B46)
        : const Color(0x475B3EB0);

    final Widget text = Text(
      label,
      textAlign: TextAlign.center,
      style: cairo(
        size: fontSize,
        weight: FontWeight.w800,
        color: AppColors.white,
      ),
    );

    return SizedBox(
      height: height,
      width: double.infinity,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(radius),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(radius),
          child: Ink(
            decoration: BoxDecoration(
              gradient: usedGradient,
              borderRadius: BorderRadius.circular(radius),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: shadow,
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: chevron && !chevronOnRight
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      text,
                      const SizedBox(width: 8),
                      const Chevron(size: 18, color: AppColors.white),
                    ],
                  )
                : Stack(
                    alignment: Alignment.center,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        child: text,
                      ),
                      if (chevronOnRight)
                        Positioned(
                          right: 22,
                          child: Transform.scale(
                            scaleX: -1,
                            child: Chevron(size: 18, color: AppColors.white),
                          ),
                        ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
