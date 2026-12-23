import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/assets.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../data/content.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/chevron.dart';
import '../widgets/primary_button.dart';
import '../widgets/top_bars.dart';

/// The daily life screen with the four situations.
class DailyScreen extends StatefulWidget {
  const DailyScreen({super.key});

  @override
  State<DailyScreen> createState() => _DailyScreenState();
}

class _DailyScreenState extends State<DailyScreen> {
  String? _open;

  String _art(String name) {
    switch (name) {
      case 'bed':
        return AppAssets.bed;
      case 'school':
        return AppAssets.school;
      case 'food':
        return AppAssets.food;
      default:
        return AppAssets.house;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);
    return AppScreen(
      background: AppColors.activitiesScreen,
      headerColor: AppColors.headerTop,
      header: AppTopBar(
        title: 'حياتي اليومية',
        icon: AppIconName.calendar,
        onBack: () => goBack(context, Routes.home),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 18),
        child: Column(
          children: <Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              decoration: BoxDecoration(
                color: AppColors.cardTitlePill,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                'ماذا أفعل في كل موقف؟',
                textAlign: TextAlign.center,
                style: cairo(
                  size: 20,
                  weight: FontWeight.w900,
                  color: AppColors.cardTitleInk,
                ),
              ),
            ),
            const SizedBox(height: 12),
            for (
              int index = 0;
              index < dailySituations.length;
              index++
            ) ...<Widget>[
              if (index > 0) const SizedBox(height: 12),
              Expanded(
                child: _SituationTile(
                  situation: dailySituations[index],
                  art: _art(dailySituations[index].art),
                  open: _open == dailySituations[index].id,
                  onTap: () => setState(() {
                    _open = _open == dailySituations[index].id
                        ? null
                        : dailySituations[index].id;
                  }),
                ),
              ),
            ],
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'التالي',
              chevron: true,
              height: 54,
              radius: 18,
              fontSize: 19,
              onTap: () {
                state.finishDaily();
                openRoute(context, Routes.activities);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SituationTile extends StatelessWidget {
  const _SituationTile({
    required this.situation,
    required this.art,
    required this.open,
    required this.onTap,
  });

  final DailySituation situation;
  final String art;
  final bool open;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.dailyBorder, width: 2),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x14253C78),
                    blurRadius: 12,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                textDirection: TextDirection.ltr,
                children: <Widget>[
                  const Chevron(size: 16, color: AppColors.dailyChevron),
                  Expanded(
                    child: Text(
                      situation.title,
                      textAlign: TextAlign.right,
                      style: cairo(
                        size: 19,
                        weight: FontWeight.w900,
                        color: AppColors.activityTitle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Image.asset(art, width: 54, height: 54, fit: BoxFit.contain),
                ],
              ),
            ),
          ),
        ),
        if (open) ...<Widget>[
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.tipBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              situation.tip,
              style: cairo(
                size: 13,
                weight: FontWeight.w600,
                height: 21 / 13,
                color: AppColors.bodyText,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
