import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../data/content.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/app_switch.dart';
import '../widgets/cards.dart';
import '../widgets/top_bars.dart';

/// The three notification switches.
class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);

    bool valueOf(String key) {
      switch (key) {
        case 'notifyTasks':
          return state.progress.notifyTasks;
        case 'notifyRewards':
          return state.progress.notifyRewards;
        default:
          return state.progress.notifyReminders;
      }
    }

    return AppScreen(
      headerColor: AppColors.headerTop,
      header: AppTopBar(
        title: 'إعدادات الإشعارات',
        icon: AppIconName.bell,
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
                    index < notificationOptions.length;
                    index++
                  ) ...<Widget>[
                    if (index > 0) const RowDivider(),
                    _SwitchRow(
                      option: notificationOptions[index],
                      value: valueOf(notificationOptions[index].key),
                      onChanged: (bool value) => state.setNotificationSwitch(
                        notificationOptions[index].key,
                        value,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 13),
            const AppHint(
              'الإشعارات بتتسجل على جهازك وبتبان في صفحة الإشعارات.',
            ),
          ],
        ),
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.option,
    required this.value,
    required this.onChanged,
  });

  final NotificationOption option;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 13, 10, 13),
        child: Row(
          children: <Widget>[
            AppSwitch(value: value, onChanged: onChanged),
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
