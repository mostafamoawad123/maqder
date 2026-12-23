import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';

import '../widgets/app_icon.dart';

/// One tile on the home screen.
class HomeCard {
  const HomeCard({
    required this.key,
    required this.lines,
    required this.icon,
    required this.gradient,
    required this.route,
  });

  final String key;
  final List<String> lines;
  final AppIconName icon;
  final Gradient gradient;
  final String route;

  String get label => lines.join(' ');
}

/// One checklist item inside a skills section.
class SectionItem {
  const SectionItem({required this.id, required this.text});

  final String id;
  final String text;
}

/// One of the two skills sections.
class SkillSection {
  const SkillSection({
    required this.key,
    required this.title,
    required this.question,
    required this.items,
    required this.next,
  });

  final String key;
  final String title;
  final String question;
  final List<SectionItem> items;
  final String next;
}

/// One situation on the daily life screen.
class DailySituation {
  const DailySituation({
    required this.id,
    required this.title,
    required this.tip,
    required this.art,
  });

  final String id;
  final String title;
  final String tip;
  final String art;
}

/// One puzzle piece of the activities game.
class ActivityPiece {
  const ActivityPiece({
    required this.id,
    required this.color,
    required this.shape,
    required this.label,
  });

  final String id;
  final Color color;
  final JigsawShape shape;
  final String label;
}

/// One achievement badge.
class BadgeInfo {
  const BadgeInfo({
    required this.id,
    required this.art,
    required this.title,
    required this.unlocked,
  });

  final String id;
  final String art;
  final String title;
  final bool unlocked;
}

/// A level of the points ladder.
class Level {
  const Level({required this.name, required this.from});

  final String name;
  final int from;
}

/// A row on the settings screen.
class SettingsRow {
  const SettingsRow({
    required this.id,
    required this.icon,
    required this.label,
    this.route,
  });

  final String id;
  final AppIconName icon;
  final String label;
  final String? route;
}

/// A row in a simple list screen (more, support).
class ListRow {
  const ListRow({
    required this.id,
    required this.icon,
    required this.label,
    this.route,
  });

  final String id;
  final AppIconName icon;
  final String label;
  final String? route;
}

/// One switch on the notification settings screen.
class NotificationOption {
  const NotificationOption({
    required this.key,
    required this.label,
    required this.hint,
  });

  final String key;
  final String label;
  final String hint;
}

/// One option on the difficulty screen.
class DifficultyOption {
  const DifficultyOption({
    required this.key,
    required this.label,
    required this.hint,
  });

  final String key;
  final String label;
  final String hint;
}

/// The six tiles of the home screen, in the order they are drawn.
const List<HomeCard> homeCards = <HomeCard>[
  HomeCard(
    key: 'others',
    lines: <String>['التعامل', 'مع الآخرين'],
    icon: AppIconName.heart,
    gradient: AppGradients.tileOthers,
    route: '/others',
  ),
  HomeCard(
    key: 'communication',
    lines: <String>['مهارات', 'التواصل'],
    icon: AppIconName.people,
    gradient: AppGradients.tileCommunication,
    route: '/communication',
  ),
  HomeCard(
    key: 'activities',
    lines: <String>['الأنشطة', 'والألعاب'],
    icon: AppIconName.brain,
    gradient: AppGradients.tileActivities,
    route: '/activities',
  ),
  HomeCard(
    key: 'daily',
    lines: <String>['حياتي', 'اليومية'],
    icon: AppIconName.calendar,
    gradient: AppGradients.tileDaily,
    route: '/daily',
  ),
  HomeCard(
    key: 'profile',
    lines: <String>['ملفي الشخصي'],
    icon: AppIconName.user,
    gradient: AppGradients.tileProfile,
    route: '/profile',
  ),
  HomeCard(
    key: 'rewards',
    lines: <String>['مكافآتي'],
    icon: AppIconName.trophy,
    gradient: AppGradients.tileRewards,
    route: '/rewards',
  ),
];

/// The two skills sections and their checklists.
const List<SkillSection> skillSections = <SkillSection>[
  SkillSection(
    key: 'communication',
    title: 'مهارات التواصل',
    question: 'كيف تتحدث بلطف؟',
    items: <SectionItem>[
      SectionItem(id: 'c1', text: 'استخدم كلمات مهذبة مثل: من فضلك - شكرًا'),
      SectionItem(id: 'c2', text: 'استمع جيدًا للآخرين'),
      SectionItem(id: 'c3', text: 'تحدث بصوت هادئ ووضوح'),
    ],
    next: '/others',
  ),
  SkillSection(
    key: 'others',
    title: 'التعامل مع الآخرين',
    question: 'كيف أكون صديقًا جيدًا؟',
    items: <SectionItem>[
      SectionItem(id: 'o1', text: 'ساعد الآخرين'),
      SectionItem(id: 'o2', text: 'شاركهم اللعب'),
      SectionItem(id: 'o3', text: 'احترم مشاعرهم'),
    ],
    next: '/daily',
  ),
];

/// The four situations of the daily life screen.
const List<DailySituation> dailySituations = <DailySituation>[
  DailySituation(
    id: 'd1',
    title: 'عند الاستيقاظ',
    tip: 'أصحى من النوم، أغسل وشي، وألبس هدومي لوحدي.',
    art: 'bed',
  ),
  DailySituation(
    id: 'd2',
    title: 'في المدرسة',
    tip: 'أسلّم على أصحابي، وأسمع كلام الميس، وأحافظ على أدواتي.',
    art: 'school',
  ),
  DailySituation(
    id: 'd3',
    title: 'عند تناول الطعام',
    tip: 'أغسل إيديا قبل الأكل، آكل بهدوء، وأقول شكرًا للي عمل الأكل.',
    art: 'food',
  ),
  DailySituation(
    id: 'd4',
    title: 'عند الخروج من المنزل',
    tip: 'ألبس الجزمة، آخد شنطتي، وأقول لماما أنا خارج.',
    art: 'house',
  ),
];

/// The five puzzle pieces, each with its own shape and colour.
const List<ActivityPiece> activityPieces = <ActivityPiece>[
  ActivityPiece(
    id: 'p1',
    color: Color(0xFF3B82F6),
    shape: JigsawShape.one,
    label: 'القطعة الزرقاء',
  ),
  ActivityPiece(
    id: 'p2',
    color: Color(0xFFF5A623),
    shape: JigsawShape.two,
    label: 'القطعة البرتقالية',
  ),
  ActivityPiece(
    id: 'p3',
    color: Color(0xFF43B97F),
    shape: JigsawShape.three,
    label: 'القطعة الخضراء',
  ),
  ActivityPiece(
    id: 'p4',
    color: Color(0xFF7C4DD8),
    shape: JigsawShape.four,
    label: 'القطعة البنفسجية',
  ),
  ActivityPiece(
    id: 'p5',
    color: Color(0xFFEF6F9B),
    shape: JigsawShape.five,
    label: 'القطعة الوردية',
  ),
];

/// Where each piece sits on the house picture: left and top as a fraction of
/// the frame, then the width, which is also the height because the spots are
/// square. The spots never overlap and stay large enough to tap on a narrow
/// phone.
const Map<String, List<double>> activitySlots = <String, List<double>>{
  'p1': <double>[0.026, 0.031, 0.26],
  'p2': <double>[0.714, 0.031, 0.26],
  'p3': <double>[0.368, 0.346, 0.26],
  'p4': <double>[0.099, 0.662, 0.26],
  'p5': <double>[0.641, 0.662, 0.26],
};

/// The achievements shown on the rewards and profile screens.
const List<BadgeInfo> badges = <BadgeInfo>[
  BadgeInfo(id: 'b1', art: 'gold', title: 'أول خطوة', unlocked: true),
  BadgeInfo(id: 'b2', art: 'blue', title: 'متحدث لبق', unlocked: true),
  BadgeInfo(id: 'b3', art: 'purple', title: 'صديق الجميع', unlocked: false),
];

/// The points ladder.
const List<Level> levels = <Level>[
  Level(name: 'مبتدئ', from: 0),
  Level(name: 'متوسط', from: 300),
  Level(name: 'متقدم', from: 600),
];

/// The level a number of points belongs to.
Level levelFor(int points) {
  Level current = levels.first;
  for (final Level level in levels) {
    if (points >= level.from) {
      current = level;
    }
  }
  return current;
}

/// The rows of the settings screen.
const List<SettingsRow> settingsRows = <SettingsRow>[
  SettingsRow(id: 's1', icon: AppIconName.user, label: 'تغيير الصورة الشخصية'),
  SettingsRow(id: 's2', icon: AppIconName.pen, label: 'تعديل البيانات'),
  SettingsRow(
    id: 's3',
    icon: AppIconName.bell,
    label: 'إعدادات الإشعارات',
    route: '/settings/notifications',
  ),
  SettingsRow(
    id: 's4',
    icon: AppIconName.gear,
    label: 'مستوى الصعوبة',
    route: '/settings/difficulty',
  ),
  SettingsRow(
    id: 's5',
    icon: AppIconName.question,
    label: 'مساعدة ودعم',
    route: '/support',
  ),
];

/// The rows of the more screen.
const List<ListRow> moreRows = <ListRow>[
  ListRow(
    id: 'm1',
    icon: AppIconName.user,
    label: 'ملفي الشخصي',
    route: '/profile',
  ),
  ListRow(
    id: 'm2',
    icon: AppIconName.trophy,
    label: 'مكافآتي',
    route: '/rewards',
  ),
  ListRow(
    id: 'm3',
    icon: AppIconName.gear,
    label: 'الإعدادات',
    route: '/settings',
  ),
  ListRow(
    id: 'm4',
    icon: AppIconName.headset,
    label: 'المساعدة والدعم',
    route: '/support',
  ),
];

/// The rows of the support screen.
const List<ListRow> supportRows = <ListRow>[
  ListRow(id: 'q1', icon: AppIconName.question, label: 'الأسئلة الشائعة'),
  ListRow(id: 'q2', icon: AppIconName.headset, label: 'التواصل مع الدعم'),
  ListRow(id: 'q3', icon: AppIconName.book, label: 'دليل الاستخدام'),
];

/// The three switches of the notification settings screen.
const List<NotificationOption> notificationOptions = <NotificationOption>[
  NotificationOption(
    key: 'notifyTasks',
    label: 'إشعارات المهام',
    hint: 'لما تخلص مهمة أو قسم',
  ),
  NotificationOption(
    key: 'notifyRewards',
    label: 'إشعارات النقاط',
    hint: 'لما تكسب نقاط',
  ),
  NotificationOption(
    key: 'notifyReminders',
    label: 'تذكير الأنشطة اليومية',
    hint: 'تذكير لو لسه محلتش حياتي اليومية',
  ),
];

/// The three options of the difficulty screen.
const List<DifficultyOption> difficultyOptions = <DifficultyOption>[
  DifficultyOption(key: 'easy', label: 'سهل', hint: 'خطوات أقل ومساعدة أكتر'),
  DifficultyOption(key: 'medium', label: 'متوسط', hint: 'خطوات عادية'),
  DifficultyOption(key: 'hard', label: 'صعب', hint: 'خطوات أكتر من غير مساعدة'),
];
