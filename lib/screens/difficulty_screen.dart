import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../data/content.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/cards.dart';
import '../widgets/check_box.dart';
import '../widgets/top_bars.dart';

/// The difficulty choice.
class DifficultyScreen extends StatelessWidget {
  const DifficultyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);

    return AppScreen(
      headerColor: AppColors.headerTop,
      header: AppTopBar(
        title: 'مستوى الصعوبة',
        icon: AppIconName.gear,
        onBack: () => goBack(context, Routes.settings),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 16, 14, 18),
        child: Column(
          children: <Widget>[
            AppCard(
              padding: const EdgeInsets.all(6),
              child: Column(
                children: <Widget>[
                  for (
                    int index = 0;
                    index < difficultyOptions.length;
                    index++
                  ) ...<Widget>[
                    if (index > 0) const RowDivider(),
                    _OptionRow(
                      option: difficultyOptions[index],
                      selected:
                          state.progress.difficulty ==
                          difficultyOptions[index].key,
                      onTap: () =>
                          state.setDifficulty(difficultyOptions[index].key),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 13),
            const AppHint('اختيارك بيتحفظ على جهازك.'),
          ],
        ),
      ),
    );
  }
}

class _OptionRow extends StatelessWidget {
  const _OptionRow({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final DifficultyOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 13, 10, 13),
        decoration: BoxDecoration(
          color: selected ? AppColors.optionOnBackground : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: <Widget>[
            CheckBox(on: selected),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    option.label,
                    textAlign: TextAlign.right,
                    style: cairo(size: 14, weight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    option.hint,
                    textAlign: TextAlign.right,
                    style: cairo(
                      size: 12,
                      weight: FontWeight.w600,
                      color: AppColors.switchHint,
                    ),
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
