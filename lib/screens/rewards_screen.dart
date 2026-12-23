import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../data/content.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/cards.dart';
import '../widgets/primary_button.dart';
import '../widgets/stars.dart';
import '../widgets/top_bars.dart';

/// The rewards screen: points, level, achievements and stars.
class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);
    final Level level = levelFor(state.progress.points);

    return AppScreen(
      headerColor: AppColors.headerTop,
      header: AppTopBar(
        title: 'مكافآتي',
        icon: AppIconName.trophy,
        onBack: () => goBack(context, Routes.home),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 16, 14, 18),
        child: Column(
          children: <Widget>[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                gradient: AppGradients.pointsCard,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: <Widget>[
                  const AppIcon(
                    AppIconName.star,
                    height: 26,
                    color: Color(0xFFFFD964),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'نقاطك',
                        style: cairo(
                          size: 12,
                          weight: FontWeight.w700,
                          color: const Color(0xD9FFFFFF),
                        ),
                      ),
                      Text(
                        '${state.progress.points}',
                        style: cairo(
                          size: 24,
                          weight: FontWeight.w900,
                          height: 1.1,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0x38FFFFFF),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      level.name,
                      style: cairo(
                        size: 12,
                        weight: FontWeight.w800,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 13),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(
                    'إنجازاتك',
                    style: cairo(size: 15, weight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: <Widget>[
                      for (final BadgeInfo badge in badges)
                        Expanded(child: _Badge(badge: badge, showState: true)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 13),
            AppCard(
              child: Column(
                children: <Widget>[
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'نجومك',
                      style: cairo(size: 15, weight: FontWeight.w800),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Stars(count: 3),
                  const SizedBox(height: 8),
                  const AppHint('كل مهمة بتخلصها بتزوّد نجومك.'),
                ],
              ),
            ),
            const SizedBox(height: 13),
            PrimaryButton(
              label: 'استمر',
              onTap: () => openRoute(context, Routes.finish),
            ),
          ],
        ),
      ),
    );
  }
}

/// One achievement badge.
class _Badge extends StatelessWidget {
  const _Badge({required this.badge, required this.showState});

  final BadgeInfo badge;
  final bool showState;

  @override
  Widget build(BuildContext context) {
    final String art = badge.art == 'gold'
        ? 'assets/images/badge-gold.png'
        : badge.art == 'blue'
        ? 'assets/images/badge-blue.png'
        : 'assets/images/badge-purple.png';

    return Opacity(
      opacity: badge.unlocked ? 1 : 0.45,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.bluePale,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: <Widget>[
            Image.asset(art, width: 60, height: 60, fit: BoxFit.contain),
            const SizedBox(height: 4),
            Text(
              badge.title,
              textAlign: TextAlign.center,
              style: cairo(
                size: 12,
                weight: FontWeight.w800,
                height: 17 / 12,
                color: AppColors.bodyText,
              ),
            ),
            if (showState) ...<Widget>[
              const SizedBox(height: 2),
              Text(
                badge.unlocked ? 'مفتوح' : 'لسه مقفول',
                style: cairo(
                  size: 10.5,
                  weight: FontWeight.w700,
                  color: AppColors.muted,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
