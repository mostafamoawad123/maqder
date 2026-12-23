import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/assets.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../widgets/app_screen.dart';

/// The closing screen with the celebration artwork.
class FinishScreen extends StatelessWidget {
  const FinishScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final EdgeInsets insets = MediaQuery.paddingOf(context);
    final double nameSize = (0.15 * width).clamp(52.0, 62.0).toDouble();
    final double lineSize = (0.08 * width).clamp(27.0, 33.0).toDouble();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: systemOverlayFor(Brightness.dark),
      child: Scaffold(
        body: DecoratedBox(
          decoration: const BoxDecoration(gradient: AppGradients.finish),
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              return Stack(
                children: <Widget>[
                  Positioned(
                    left: -0.34 * width,
                    bottom: 74 + insets.bottom,
                    width: 1.68 * width,
                    child: Image.asset(
                      AppAssets.cheerBoy,
                      fit: BoxFit.fitWidth,
                    ),
                  ),
                  Column(
                    children: <Widget>[
                      SafeArea(
                        bottom: false,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(8, 18, 8, 0),
                          child: Column(
                            children: <Widget>[
                              Text(
                                'معاً نقدر',
                                textAlign: TextAlign.center,
                                style: cairo(
                                  size: nameSize,
                                  weight: FontWeight.w900,
                                  height: 1.1,
                                  color: AppColors.navy,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'لأنك قادر على\nتحقيق أحلامك',
                                textAlign: TextAlign.center,
                                style: cairo(
                                  size: lineSize,
                                  weight: FontWeight.w900,
                                  height: 1.35,
                                  color: AppColors.navy,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => goHome(context),
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.fromLTRB(
                            14,
                            20,
                            14,
                            22 + insets.bottom,
                          ),
                          decoration: const BoxDecoration(
                            gradient: AppGradients.aboutPanel,
                            boxShadow: <BoxShadow>[
                              BoxShadow(
                                color: Color(0x335B34A8),
                                blurRadius: 20,
                                offset: Offset(0, -8),
                              ),
                            ],
                          ),
                          child: Text(
                            'استمر في المحاولة .. أنت مميز!',
                            textAlign: TextAlign.center,
                            style: cairo(
                              size: 19,
                              weight: FontWeight.w900,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
