import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../data/content.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/avatar.dart';
import '../widgets/cards.dart';
import '../widgets/top_bars.dart';

/// The profile screen: who is signed in, points and achievements.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);
    final Level level = levelFor(state.progress.points);
    final int percent = ((state.progress.points / 600) * 100).round().clamp(
      0,
      100,
    );

    return AppScreen(
      headerColor: AppColors.headerTop,
      header: AppTopBar(
        title: 'ملفي الشخصي',
        icon: AppIconName.user,
        onBack: () => goBack(context, Routes.home),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 16, 14, 18),
        child: Column(
          children: <Widget>[
            AppCard(
              radius: 24,
              padding: const EdgeInsets.all(16),
              child: Row(
                textDirection: TextDirection.ltr,
                children: <Widget>[
                  GestureDetector(
                    onTap: () => openRoute(context, Routes.settingsPhoto),
                    child: Avatar(
                      size: 112,
                      photo: state.avatarBytes,
                      background: AppColors.avatarBackgroundSoft,
                    ),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      children: <Widget>[
                        Text(
                          state.progress.displayName,
                          textAlign: TextAlign.center,
                          style: cairo(size: 20, weight: FontWeight.w900),
                        ),
                        if (state.progress.email.isNotEmpty) ...<Widget>[
                          const SizedBox(height: 2),
                          Text(
                            state.progress.email,
                            textAlign: TextAlign.right,
                            textDirection: TextDirection.ltr,
                            style: cairo(
                              size: 13,
                              weight: FontWeight.w600,
                              color: AppColors.profileEmail,
                            ),
                          ),
                        ],
                        const SizedBox(height: 9),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.levelPillBackground,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            'المستوى الحالي\n${level.name}',
                            textAlign: TextAlign.center,
                            style: cairo(
                              size: 13.5,
                              weight: FontWeight.w800,
                              height: 1.45,
                              color: AppColors.levelPillInk,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            AppCard(
              radius: 22,
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const AppIcon(
                        AppIconName.star,
                        height: 26,
                        color: AppColors.starBig,
                      ),
                      const SizedBox(width: 9),
                      Text(
                        'نقاطك',
                        style: cairo(size: 16, weight: FontWeight.w900),
                      ),
                      const Spacer(),
                      Text(
                        '${state.progress.points}',
                        style: cairo(
                          size: 20,
                          weight: FontWeight.w900,
                          color: AppColors.pointsValue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      height: 12,
                      color: AppColors.progressTrack,
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: percent / 100,
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: AppGradients.progress,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            AppCard(
              child: Column(
                children: <Widget>[
                  CardPill(text: 'إنجازاتك'),
                  const SizedBox(height: 10),
                  Row(
                    children: <Widget>[
                      for (final BadgeInfo badge in badges)
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.blueSoft,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Opacity(
                              opacity: badge.unlocked ? 1 : 0.45,
                              child: Image.asset(
                                badge.art == 'gold'
                                    ? 'assets/images/badge-gold.png'
                                    : badge.art == 'blue'
                                    ? 'assets/images/badge-blue.png'
                                    : 'assets/images/badge-purple.png',
                                width: 60,
                                height: 60,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
