import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';
import 'app_icon.dart';

/// The square (or round) tick box used by checklists and options.
class CheckBox extends StatelessWidget {
  const CheckBox({super.key, required this.on, this.circle = false});

  final bool on;
  final bool circle;

  @override
  Widget build(BuildContext context) {
    if (circle) {
      return Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: on ? AppColors.checkGreen : AppColors.white,
          shape: BoxShape.circle,
          border: on ? null : Border.all(color: AppColors.boxBorder, width: 2),
        ),
        child: on
            ? const Center(
                child: AppIcon(
                  AppIconName.check,
                  height: 11,
                  color: AppColors.white,
                ),
              )
            : null,
      );
    }
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: on ? AppColors.boxOn : AppColors.white,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: on ? AppColors.boxOn : AppColors.boxBorder,
          width: 2,
        ),
      ),
      child: on
          ? const Center(
              child: AppIcon(
                AppIconName.check,
                height: 10,
                color: AppColors.white,
              ),
            )
          : null,
    );
  }
}
