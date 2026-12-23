import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';
import 'app_icon.dart';

/// A row of stars, filled up to [count].
class Stars extends StatelessWidget {
  const Stars({super.key, required this.count, this.total = 3, this.size = 26});

  final int count;
  final int total;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List<Widget>.generate(total, (int index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: AppIcon(
            AppIconName.star,
            height: size,
            color: index < count ? AppColors.star : AppColors.starEmpty,
          ),
        );
      }),
    );
  }
}
