import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/assets.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../widgets/app_screen.dart';
import '../widgets/app_icon.dart';
import '../widgets/backdrops.dart';
import '../widgets/primary_button.dart';

/// The "well done" screen shown after finishing a task.
class CongratsScreen extends StatelessWidget {
  const CongratsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: systemOverlayFor(Brightness.dark),
      child: Scaffold(
        backgroundColor: AppColors.screen,
        body: Stack(
          children: <Widget>[
            const Positioned.fill(child: CongratsBackdrop()),
            Column(
              children: <Widget>[
                Expanded(
                  child: Column(
                    children: <Widget>[
                      const SizedBox(height: 18),
                      SizedBox(
                        width: 0.6 * MediaQuery.sizeOf(context).width,
                        child: const AppImageForTrophy(),
                      ),
                      Transform.translate(
                        offset: const Offset(0, -30),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          decoration: const BoxDecoration(
                            gradient: AppGradients.ribbon,
                            boxShadow: <BoxShadow>[
                              BoxShadow(
                                color: Color(0x42C68408),
                                blurRadius: 20,
                                offset: Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              'أحسنت!',
                              style: cairo(
                                size: 44,
                                weight: FontWeight.w900,
                                height: 1.15,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        'لقد أتممت المهمة بنجاح',
                        textAlign: TextAlign.center,
                        style: cairo(
                          size: 21,
                          weight: FontWeight.w900,
                          color: AppColors.congratsText,
                        ),
                      ),
                      const SizedBox(height: 22),
                      const _GoldStars(),
                      const Spacer(),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    0.07 * MediaQuery.sizeOf(context).width,
                    0,
                    0.07 * MediaQuery.sizeOf(context).width,
                    30,
                  ),
                  child: PrimaryButton(
                    label: 'متابعة',
                    height: 56,
                    radius: 18,
                    fontSize: 18,
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: <Color>[
                        AppColors.purpleBanner,
                        AppColors.purpleBannerDark,
                      ],
                    ),
                    onTap: () => goHome(context),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// The gold trophy artwork.
class AppImageForTrophy extends StatelessWidget {
  const AppImageForTrophy({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Color(0x38AA6E08),
            blurRadius: 16,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Image.asset(AppAssets.trophy, fit: BoxFit.contain),
    );
  }
}

/// The three big gold stars.
class _GoldStars extends StatelessWidget {
  const _GoldStars();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        for (int index = 0; index < 3; index++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (Rect bounds) =>
                  AppGradients.congratsStars.createShader(bounds),
              child: const AppIcon(
                AppIconName.star,
                height: 46,
                color: AppColors.white,
              ),
            ),
          ),
      ],
    );
  }
}
