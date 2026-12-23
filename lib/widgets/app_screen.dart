import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';

/// The frame every page sits in: a background colour, an optional header that
/// runs behind the status bar, a body and an optional bottom bar.
class AppScreen extends StatelessWidget {
  const AppScreen({
    super.key,
    required this.body,
    this.background = AppColors.screen,
    this.header,
    this.headerColor,
    this.bottom,
    this.bottomColor = AppColors.white,
    this.statusBarIcons = Brightness.light,
  });

  final Widget body;
  final Color background;
  final Widget? header;

  /// Colour of the strip behind the status bar; matches the header.
  final Color? headerColor;
  final Widget? bottom;
  final Color bottomColor;

  /// Colour of the status bar icons drawn over the header.
  final Brightness statusBarIcons;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: systemOverlayFor(statusBarIcons),
      child: Scaffold(
        backgroundColor: background,
        body: Column(
          children: <Widget>[
            if (header != null)
              ColoredBox(
                color: headerColor ?? background,
                child: SafeArea(bottom: false, child: header!),
              ),
            Expanded(child: body),
            if (bottom != null)
              ColoredBox(
                color: bottomColor,
                child: SafeArea(top: false, child: bottom!),
              ),
          ],
        ),
      ),
    );
  }
}

/// The status bar style used with a given icon colour.
SystemUiOverlayStyle systemOverlayFor(Brightness icons) {
  return SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: icons,
    statusBarBrightness: icons == Brightness.light
        ? Brightness.dark
        : Brightness.light,
  );
}
