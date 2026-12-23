import 'package:material_ui/material_ui.dart';

import '../core/assets.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../data/content.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/cards.dart';
import '../widgets/primary_button.dart';
import '../widgets/top_bars.dart';

/// The help and support screen.
class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      headerColor: AppColors.headerTop,
      header: AppTopBar(
        title: 'المساعدة والدعم',
        icon: AppIconName.question,
        onBack: () => goBack(context, Routes.home),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 16, 14, 18),
        child: Column(
          children: <Widget>[
            AppCard(
              center: true,
              child: Column(
                children: <Widget>[
                  Text(
                    'نحن هنا لمساعدتك دائمًا',
                    style: cairo(size: 15, weight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 210),
                    child: Image.asset(AppAssets.support, fit: BoxFit.contain),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 13),
            AppCard(
              padding: const EdgeInsets.all(6),
              child: Column(
                children: <Widget>[
                  for (
                    int index = 0;
                    index < supportRows.length;
                    index++
                  ) ...<Widget>[
                    if (index > 0) const RowDivider(),
                    AppListRow(
                      icon: supportRows[index].icon,
                      label: supportRows[index].label,
                      onTap: () {},
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 13),
            PrimaryButton(label: 'رجوع للرئيسية', onTap: () => goHome(context)),
          ],
        ),
      ),
    );
  }
}
