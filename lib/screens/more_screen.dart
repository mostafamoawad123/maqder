import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../data/content.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/cards.dart';
import '../widgets/top_bars.dart';

/// The more screen with the extra destinations.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);

    return AppScreen(
      headerColor: AppColors.headerTop,
      header: AppTopBar(
        title: 'المزيد',
        icon: AppIconName.more,
        onBack: () => goBack(context, Routes.home),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 16, 14, 18),
        child: AppCard(
          padding: const EdgeInsets.all(6),
          child: Column(
            children: <Widget>[
              for (int index = 0; index < moreRows.length; index++) ...<Widget>[
                if (index > 0) const RowDivider(),
                AppListRow(
                  icon: moreRows[index].icon,
                  label: moreRows[index].label,
                  onTap: () => openRoute(context, moreRows[index].route!),
                ),
              ],
            ],
          ),
        ),
      ),
      bottom: AppBottomNav(
        active: NavTab.more,
        unread: state.unreadCount,
        onSelect: (NavTab tab) => selectTab(context, tab),
      ),
    );
  }
}
