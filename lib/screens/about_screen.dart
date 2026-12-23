import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/assets.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../widgets/app_screen.dart';
import '../widgets/app_image.dart';
import '../widgets/backdrops.dart';
import '../widgets/top_bars.dart';

/// The "about the app" screen.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final EdgeInsets insets = MediaQuery.paddingOf(context);
    final double nameSize = (0.17 * width).clamp(50.0, 66.0).toDouble();
    final double taglineSize = (0.064 * width).clamp(21.0, 27.0).toDouble();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: systemOverlayFor(Brightness.dark),
      child: Scaffold(
        body: DecoratedBox(
          decoration: const BoxDecoration(gradient: AppGradients.aboutBackdrop),
          child: Column(
            children: <Widget>[
              SafeArea(
                bottom: false,
                child: AppPlainTopBar(
                  title: '',
                  transparent: true,
                  onBack: () => goBack(context, Routes.launch),
                ),
              ),
              Expanded(
                child: Column(
                  children: <Widget>[
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Flexible(
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 340,
                                ),
                                child: const AppImage(AppAssets.brandFigures),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'معاً نقدر',
                              textAlign: TextAlign.center,
                              style: cairo(
                                size: nameSize,
                                weight: FontWeight.w900,
                                height: 1.2,
                                color: AppColors.navy,
                                letterSpacing: -0.4,
                              ),
                            ),
                            Text(
                              'معاً.. لحياة أفضل',
                              textAlign: TextAlign.center,
                              style: cairo(
                                size: taglineSize,
                                weight: FontWeight.w700,
                                color: AppColors.navy,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const AboutHill(),
                    GestureDetector(
                      onTap: () => openRoute(context, Routes.login),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.fromLTRB(
                          20,
                          18,
                          20,
                          24 + insets.bottom,
                        ),
                        decoration: const BoxDecoration(
                          gradient: AppGradients.aboutPanel,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(24),
                          ),
                        ),
                        child: Text(
                          'تطبيق يدعم ذوي التوحد ويساعدهم على التفاعل مع المجتمع وتعلم المهارات الحياتية اليومية',
                          textAlign: TextAlign.center,
                          style: cairo(
                            size: 18,
                            weight: FontWeight.w800,
                            height: 1.75,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
