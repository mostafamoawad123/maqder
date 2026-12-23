import 'package:material_ui/material_ui.dart';

/// A piece of artwork from the app's assets folder.
class AppImage extends StatelessWidget {
  const AppImage(
    this.asset, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.semanticLabel,
  });

  final String asset;
  final double? width;
  final double? height;
  final BoxFit fit;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      width: width,
      height: height,
      fit: fit,
      semanticLabel: semanticLabel,
      filterQuality: FilterQuality.medium,
    );
  }
}
