import 'app_note.dart';

/// Everything the app keeps on the device.
class AppProgress {
  AppProgress({
    this.name = '',
    this.email = '',
    this.authed = false,
    this.points = 250,
    Map<String, bool>? done,
    Map<String, bool>? checked,
    List<AppNote>? notes,
    this.notifyTasks = true,
    this.notifyRewards = true,
    this.notifyReminders = true,
    this.difficulty = 'easy',
  }) : done = done ?? <String, bool>{...defaultDone},
       checked = checked ?? <String, bool>{...defaultChecked},
       notes = notes ?? <AppNote>[];

  /// Sections that were already completed.
  static const Map<String, bool> defaultDone = <String, bool>{
    'communication': false,
    'others': false,
    'daily': false,
    'activities': false,
  };

  /// Checklist items ticked on a fresh install.
  static const Map<String, bool> defaultChecked = <String, bool>{
    'c1': true,
    'c2': true,
    'c3': true,
    'o1': true,
    'o2': true,
    'o3': true,
  };

  final String name;
  final String email;
  final bool authed;
  final int points;
  final Map<String, bool> done;
  final Map<String, bool> checked;
  final List<AppNote> notes;
  final bool notifyTasks;
  final bool notifyRewards;
  final bool notifyReminders;
  final String difficulty;

  AppProgress copyWith({
    String? name,
    String? email,
    bool? authed,
    int? points,
    Map<String, bool>? done,
    Map<String, bool>? checked,
    List<AppNote>? notes,
    bool? notifyTasks,
    bool? notifyRewards,
    bool? notifyReminders,
    String? difficulty,
  }) {
    return AppProgress(
      name: name ?? this.name,
      email: email ?? this.email,
      authed: authed ?? this.authed,
      points: points ?? this.points,
      done: done ?? <String, bool>{...this.done},
      checked: checked ?? <String, bool>{...this.checked},
      notes: notes ?? List<AppNote>.from(this.notes),
      notifyTasks: notifyTasks ?? this.notifyTasks,
      notifyRewards: notifyRewards ?? this.notifyRewards,
      notifyReminders: notifyReminders ?? this.notifyReminders,
      difficulty: difficulty ?? this.difficulty,
    );
  }

  /// The name shown on the home screen and in the profile.
  ///
  /// Falls back to the part of the email before the @ when no name was saved.
  String get displayName {
    final String trimmed = name.trim();
    if (trimmed.isNotEmpty) {
      return trimmed;
    }
    final String mail = email.trim();
    if (mail.isEmpty) {
      return '';
    }
    return mail.split('@').first;
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'authed': authed,
      'points': points,
      'done': done,
      'checked': checked,
      'notes': notes.map((AppNote note) => note.toJson()).toList(),
      'notifyTasks': notifyTasks,
      'notifyRewards': notifyRewards,
      'notifyReminders': notifyReminders,
      'difficulty': difficulty,
    };
  }

  static AppProgress fromJson(Map<String, dynamic> json) {
    String text(Object? value) => value is String ? value : '';

    Map<String, bool> flags(Object? value, Map<String, bool> base) {
      final Map<String, bool> result = <String, bool>{...base};
      if (value is Map) {
        value.forEach((Object? key, Object? flag) {
          if (key is String && flag is bool) {
            result[key] = flag;
          }
        });
      }
      return result;
    }

    final List<AppNote> notes = <AppNote>[];
    final Object? rawNotes = json['notes'];
    if (rawNotes is List) {
      for (final Object? item in rawNotes) {
        if (item is Map) {
          notes.add(AppNote.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }

    // Older builds stored a placeholder name; treat it as "no name saved".
    String name = text(json['name']);
    if (name == 'أحمد') {
      name = '';
    }

    return AppProgress(
      name: name,
      email: text(json['email']),
      authed: json['authed'] == true,
      points: json['points'] is int ? json['points'] as int : 250,
      done: flags(json['done'], defaultDone),
      checked: flags(json['checked'], defaultChecked),
      notes: notes,
      notifyTasks: json['notifyTasks'] is bool
          ? json['notifyTasks'] as bool
          : true,
      notifyRewards: json['notifyRewards'] is bool
          ? json['notifyRewards'] as bool
          : true,
      notifyReminders: json['notifyReminders'] is bool
          ? json['notifyReminders'] as bool
          : true,
      difficulty: json['difficulty'] is String
          ? json['difficulty'] as String
          : 'easy',
    );
  }
}
