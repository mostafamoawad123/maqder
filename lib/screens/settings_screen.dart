import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../data/content.dart';
import '../models/app_note.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/app_text_field.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/cards.dart';
import '../widgets/primary_button.dart';
import '../widgets/top_bars.dart';

/// The settings screen: photo, details, switches, difficulty and sign out.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _editing = false;
  late TextEditingController _name;
  late TextEditingController _email;
  String _message = '';
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started) {
      _started = true;
      _name = TextEditingController(text: AppScope.of(context).progress.name);
      _email = TextEditingController(text: AppScope.of(context).progress.email);
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  void _saveDetails() {
    final AppState state = AppScope.of(context);
    state.saveProfile(name: _name.text, email: _email.text);
    state.addNote(
      kind: AppNote.account,
      title: 'تحديث البيانات',
      body: 'الاسم والبريد اتحفظوا على جهازك',
    );
    setState(() {
      _editing = false;
      _message = 'بياناتك اتحفظت.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);

    return AppScreen(
      headerColor: AppColors.headerTop,
      header: AppTopBar(
        title: 'الإعدادات',
        icon: AppIconName.gear,
        onBack: () => goBack(context, Routes.home),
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
                    index < settingsRows.length;
                    index++
                  ) ...<Widget>[
                    if (index > 0) const RowDivider(),
                    AppListRow(
                      icon: settingsRows[index].icon,
                      label: settingsRows[index].label,
                      highlighted: settingsRows[index].id == 's2' && _editing,
                      onTap: () {
                        final SettingsRow row = settingsRows[index];
                        setState(() {
                          _message = '';
                        });
                        if (row.id == 's1') {
                          openRoute(context, Routes.settingsPhoto);
                        } else if (row.id == 's2') {
                          setState(() {
                            _editing = !_editing;
                          });
                          _name.text = state.progress.name;
                          _email.text = state.progress.email;
                        } else if (row.route != null) {
                          openRoute(context, row.route!);
                        }
                      },
                    ),
                  ],
                ],
              ),
            ),
            if (_editing) ...<Widget>[
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  children: <Widget>[
                    AppTextField(
                      controller: _name,
                      hint: 'الاسم الكامل',
                      icon: AppIconName.user,
                    ),
                    const SizedBox(height: 12),
                    AppTextField(
                      controller: _email,
                      hint: 'البريد الإلكتروني',
                      icon: AppIconName.mail,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 12),
                    PrimaryButton(label: 'حفظ', onTap: _saveDetails),
                  ],
                ),
              ),
            ],
            if (_message.isNotEmpty) ...<Widget>[
              const SizedBox(height: 12),
              Text(
                _message,
                textAlign: TextAlign.center,
                style: cairo(
                  size: 12.5,
                  weight: FontWeight.w700,
                  height: 20 / 12.5,
                  color: AppColors.success,
                ),
              ),
            ],
            const SizedBox(height: 13),
            PrimaryButton(
              label: 'تسجيل الخروج',
              tone: PrimaryButtonTone.danger,
              onTap: () => signOut(context),
            ),
          ],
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
