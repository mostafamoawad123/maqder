import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../core/assets.dart';
import '../core/theme.dart';

/// The round avatar shown on the home screen and in the profile.
///
/// Shows the chosen photo when there is one, otherwise the app's artwork.
class Avatar extends StatelessWidget {
  const Avatar({
    super.key,
    required this.size,
    required this.photo,
    this.background = AppColors.avatarBackgroundSoft,
  });

  final double size;
  final Uint8List? photo;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      clipBehavior: Clip.antiAlias,
      child: photo != null
          ? Image.memory(
              photo!,
              width: size,
              height: size,
              fit: BoxFit.cover,
              gaplessPlayback: true,
            )
          : Image.asset(
              AppAssets.avatarBoy,
              width: size,
              height: size,
              fit: BoxFit.cover,
            ),
    );
  }
}
