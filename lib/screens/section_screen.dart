import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/assets.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../data/content.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/cards.dart';
import '../widgets/check_box.dart';
import '../widgets/primary_button.dart';
import '../widgets/top_bars.dart';

/// A skills section with its checklist.
class SectionScreen extends StatelessWidget {
  const SectionScreen({super.key, required this.which});

  /// Either `communication` or `others`.
  final String which;

  @override
  Widget build(BuildContext context) {
    final SkillSection section = skillSections.firstWhere(
      (SkillSection item) => item.key == which,
    );
    final AppState state = AppScope.of(context);
    final bool allChecked = section.items.every(
      (SectionItem item) => state.progress.checked[item.id] == true,
    );
    final String art = which == 'communication'
        ? AppAssets.talking
        : AppAssets.friends;

    return AppScreen(
      headerColor: AppColors.headerTop,
      header: AppTopBar(
        title: section.title,
        icon: AppIconName.book,
        onBack: () => goBack(context, Routes.home),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            AspectRatio(
              aspectRatio: 2,
              child: Image.asset(
                art,
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.64),
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -20),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: AppCard(
                  radius: 26,
                  padding: const EdgeInsets.fromLTRB(14, 16, 14, 14),
                  child: Column(
                    children: <Widget>[
                      CardPill(text: section.question),
                      const SizedBox(height: 14),
                      for (
                        int index = 0;
                        index < section.items.length;
                        index++
                      ) ...<Widget>[
                        if (index > 0) const SizedBox(height: 9),
                        _CheckRow(
                          item: section.items[index],
                          on:
                              state.progress.checked[section.items[index].id] ==
                              true,
                          onTap: () =>
                              state.toggleCheck(section.items[index].id),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: PrimaryButton(
                label: 'التالي',
                chevronOnRight: true,
                height: 56,
                radius: 18,
                onTap: () {
                  if (allChecked) {
                    state.finishSection(which, section.title);
                    openRoute(context, Routes.congrats);
                  } else {
                    openRoute(context, section.next);
                  }
                },
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _CheckRow extends StatelessWidget {
  const _CheckRow({required this.item, required this.on, required this.onTap});

  final SectionItem item;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.checkBorder),
          boxShadow: const <BoxShadow>[
            BoxShadow(
              color: Color(0x0D1F3A63),
              blurRadius: 7,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: <Widget>[
            CheckBox(on: on, circle: true),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                item.text,
                style: cairo(
                  size: 15,
                  weight: FontWeight.w800,
                  height: 25 / 15,
                  color: AppColors.checkInk,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
