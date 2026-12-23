import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/format.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../models/app_note.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/cards.dart';
import '../widgets/primary_button.dart';
import '../widgets/top_bars.dart';

/// The notifications list: what the person did in the app.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        AppScope.of(context).markNotesRead();
      }
    });
  }

  AppIconName _iconFor(String kind) {
    switch (kind) {
      case AppNote.points:
        return AppIconName.star;
      case AppNote.reminder:
        return AppIconName.calendar;
      case AppNote.account:
        return AppIconName.user;
      default:
        return AppIconName.check;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);
    final List<AppNote> notes = List<AppNote>.from(state.progress.notes)
      ..sort((AppNote a, AppNote b) => b.ts.compareTo(a.ts));

    return AppScreen(
      headerColor: AppColors.headerTop,
      header: AppTopBar(
        title: 'الإشعارات',
        icon: AppIconName.bell,
        onBack: () => goBack(context, Routes.home),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 16, 14, 18),
        child: Column(
          children: <Widget>[
            if (notes.isEmpty)
              AppCard(
                padding: const EdgeInsets.fromLTRB(18, 26, 18, 26),
                child: Column(
                  children: <Widget>[
                    const AppIcon(
                      AppIconName.bell,
                      height: 26,
                      color: AppColors.blue,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'مفيش إشعارات لسه. أول ما تخلص مهمة أو تكسب نقاط هتلاقيها هنا.',
                      textAlign: TextAlign.center,
                      style: cairo(
                        size: 15,
                        weight: FontWeight.w600,
                        height: 1.6,
                        color: AppColors.emptyText,
                      ),
                    ),
                  ],
                ),
              )
            else
              AppCard(
                padding: const EdgeInsets.all(6),
                child: Column(
                  children: <Widget>[
                    for (
                      int index = 0;
                      index < notes.length;
                      index++
                    ) ...<Widget>[
                      if (index > 0) const RowDivider(),
                      _NoteRow(
                        note: notes[index],
                        icon: _iconFor(notes[index].kind),
                      ),
                    ],
                  ],
                ),
              ),
            if (notes.isNotEmpty) ...<Widget>[
              const SizedBox(height: 13),
              PrimaryButton(label: 'مسح كل الإشعارات', onTap: state.clearNotes),
            ],
          ],
        ),
      ),
      bottom: AppBottomNav(
        active: NavTab.notifications,
        unread: state.unreadCount,
        onSelect: (NavTab tab) => selectTab(context, tab),
      ),
    );
  }
}

class _NoteRow extends StatelessWidget {
  const _NoteRow({required this.note, required this.icon});

  final AppNote note;
  final AppIconName icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 12, 10, 12),
      decoration: BoxDecoration(
        color: note.read ? Colors.transparent : AppColors.noteUnread,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          RowIconChip(icon: icon),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  note.title,
                  style: cairo(
                    size: 13.5,
                    weight: FontWeight.w800,
                    height: 20 / 13.5,
                  ),
                ),
                if (note.body.isNotEmpty) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    note.body,
                    style: cairo(
                      size: 13,
                      weight: FontWeight.w600,
                      color: AppColors.emptyText,
                    ),
                  ),
                ],
                const SizedBox(height: 2),
                Text(
                  timeAgo(note.ts),
                  style: cairo(
                    size: 11.5,
                    weight: FontWeight.w600,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
