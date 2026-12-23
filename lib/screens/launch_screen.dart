import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/assets.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../widgets/app_screen.dart';
import '../widgets/app_image.dart';
import '../widgets/backdrops.dart';
import '../widgets/chevron.dart';

/// The first screen: logo, name and the two ways in.
class LaunchScreen extends StatelessWidget {
  const LaunchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final EdgeInsets insets = MediaQuery.paddingOf(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: systemOverlayFor(Brightness.dark),
      child: Scaffold(
        backgroundColor: AppColors.launchBackground,
        body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final double w = constraints.maxWidth;
            final double h = constraints.maxHeight;
            final double panelHeight = 0.205 * h + insets.bottom;

            return Stack(
              children: <Widget>[
                const Positioned.fill(child: LaunchBackdrop()),
                Positioned(
                  top: 0.133 * h,
                  left: 0.2435 * w,
                  width: 0.507 * w,
                  height: 0.163 * h,
                  child: const AppImage(AppAssets.logo, fit: BoxFit.contain),
                ),
                Positioned(
                  top: 0.299 * h,
                  left: 0,
                  right: 0,
                  child: Text(
                    'معاً نقدر',
                    textAlign: TextAlign.center,
                    style: cairo(
                      size: 0.125 * w,
                      weight: FontWeight.w900,
                      height: 1,
                      color: AppColors.launchNavy,
                      letterSpacing: -0.01 * 0.125 * w,
                    ),
                  ),
                ),
                Positioned(
                  top: 0.383 * h,
                  left: 0,
                  right: 0,
                  child: Text(
                    'معاً.. لحياة أفضل',
                    textAlign: TextAlign.center,
                    style: cairo(
                      size: 0.058 * w,
                      weight: FontWeight.w900,
                      height: 1,
                      color: AppColors.launchNavy,
                    ),
                  ),
                ),
                Positioned(
                  top: 0.43 * h,
                  left: 0.1526 * w,
                  width: 0.713 * w,
                  height: 0.365 * h,
                  child: const AppImage(
                    AppAssets.launchBoy,
                    fit: BoxFit.contain,
                  ),
                ),
                Positioned(
                  left: 0.021 * w,
                  right: 0.021 * w,
                  bottom: 0,
                  height: panelHeight,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      0,
                      0.035 * h,
                      0,
                      insets.bottom,
                    ),
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(22),
                      ),
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: Color(0x12152A6D),
                          blurRadius: 26,
                          offset: Offset(0, -10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: <Widget>[
                        GestureDetector(
                          onTap: () => openRoute(context, Routes.login),
                          child: Container(
                            width: 0.785 * w,
                            height: 0.166 * w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColors.purpleDeep,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: const <BoxShadow>[
                                BoxShadow(
                                  color: Color(0x47663EC3),
                                  blurRadius: 14,
                                  offset: Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Text(
                              'ابدأ الآن',
                              style: cairo(
                                size: 0.054 * w,
                                weight: FontWeight.w900,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ),
                        Flexible(child: SizedBox(height: 0.0623 * w)),
                        GestureDetector(
                          onTap: () => openRoute(context, Routes.about),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Text(
                                'عن التطبيق',
                                style: cairo(
                                  size: 0.056 * w,
                                  weight: FontWeight.w900,
                                  color: AppColors.launchNavy,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Chevron(
                                size: 18,
                                flip: true,
                                color: AppColors.launchNavy,
                              ),
                            ],
                          ),
                        ),
                      ],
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
