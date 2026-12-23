import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_note.dart';
import '../models/app_progress.dart';

/// Holds the saved progress and writes every change back to the device.
class AppState extends ChangeNotifier {
  static const String _progressKey = 'aq.progress.v2';
  static const String _avatarKey = 'aq.avatar.v1';

  AppProgress _progress = AppProgress();
  String _avatar = '';
  Uint8List? _avatarBytes;
  SharedPreferences? _prefs;

  AppProgress get progress => _progress;

  /// The chosen photo, already decoded, or null when the artwork is used.
  Uint8List? get avatarBytes => _avatarBytes;

  bool get hasUnread => _progress.notes.any((AppNote note) => !note.read);

  int get unreadCount =>
      _progress.notes.where((AppNote note) => !note.read).length;

  /// Reads everything that was saved on this device.
  Future<void> load() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    _prefs = prefs;

    final String? raw = prefs.getString(_progressKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        final Object? decoded = jsonDecode(raw);
        if (decoded is Map) {
          _progress = AppProgress.fromJson(Map<String, dynamic>.from(decoded));
        }
      } catch (_) {
        // A damaged value falls back to a fresh state.
      }
    }

    final String? avatar = prefs.getString(_avatarKey);
    if (avatar != null && avatar.isNotEmpty) {
      _avatar = avatar;
      _avatarBytes = base64Decode(avatar);
    }
  }

  void _save() {
    final SharedPreferences? prefs = _prefs;
    if (prefs == null) {
      return;
    }
    prefs.setString(_progressKey, jsonEncode(_progress.toJson()));
  }

  void _commit(AppProgress next) {
    _progress = next;
    _save();
    notifyListeners();
  }

  /// Saves the name and email typed by the person.
  void saveProfile({required String name, required String email}) {
    final String cleanName = name.trim();
    final String cleanEmail = email.trim();
    _commit(
      _progress.copyWith(
        name: cleanName.isEmpty && cleanEmail.isNotEmpty
            ? cleanEmail.split('@').first
            : cleanName,
        email: cleanEmail,
      ),
    );
  }

  /// Marks the person as signed in, keeping whatever name is known.
  void signIn({String? name, required String email}) {
    final String cleanEmail = email.trim();
    final String cleanName = (name ?? '').trim();
    _commit(
      _progress.copyWith(
        authed: true,
        email: cleanEmail,
        name: cleanName.isNotEmpty
            ? cleanName
            : (_progress.name.trim().isNotEmpty
                  ? _progress.name
                  : (cleanEmail.isEmpty ? '' : cleanEmail.split('@').first)),
      ),
    );
  }

  /// Signs the person out; the saved name, email and progress stay.
  void signOut() {
    _commit(_progress.copyWith(authed: false));
  }

  void toggleCheck(String id) {
    final Map<String, bool> next = <String, bool>{..._progress.checked};
    next[id] = !(next[id] ?? false);
    _commit(_progress.copyWith(checked: next));
  }

  /// Adds 50 points and marks a section as done, once.
  void finishSection(String section, String title) {
    if (_progress.done[section] == true) {
      return;
    }
    final Map<String, bool> done = <String, bool>{..._progress.done};
    done[section] = true;
    _commit(_progress.copyWith(points: _progress.points + 50, done: done));
    addNote(kind: AppNote.task, title: 'أكملت $title', body: 'خدت 50 نقطة');
  }

  /// Marks the daily section as done and adds its points, once.
  void finishDaily() {
    if (_progress.done['daily'] == true) {
      return;
    }
    final Map<String, bool> done = <String, bool>{..._progress.done};
    done['daily'] = true;
    _commit(_progress.copyWith(points: _progress.points + 50, done: done));
    addNote(
      kind: AppNote.task,
      title: 'أكملت حياتي اليومية',
      body: 'خدت 50 نقطة',
    );
  }

  /// Marks the activities section as done and adds its points, once.
  void finishActivities() {
    if (_progress.done['activities'] == true) {
      return;
    }
    final Map<String, bool> done = <String, bool>{..._progress.done};
    done['activities'] = true;
    _commit(_progress.copyWith(points: _progress.points + 50, done: done));
    addNote(
      kind: AppNote.points,
      title: 'نقاط جديدة',
      body: 'خدت 50 نقطة من الأنشطة والألعاب',
    );
  }

  /// Records one entry in the notifications list, if its switch is on.
  void addNote({
    required String kind,
    required String title,
    String body = '',
  }) {
    final bool allowed;
    if (kind == AppNote.points) {
      allowed = _progress.notifyRewards;
    } else if (kind == AppNote.reminder) {
      allowed = _progress.notifyReminders;
    } else if (kind == AppNote.task) {
      allowed = _progress.notifyTasks;
    } else {
      allowed = true;
    }
    if (!allowed) {
      return;
    }

    final Random random = Random();
    final AppNote note = AppNote(
      id:
          'n${DateTime.now().microsecondsSinceEpoch}'
          '${random.nextInt(46656).toRadixString(36)}',
      ts: DateTime.now(),
      title: title,
      body: body,
      kind: kind,
      read: false,
    );
    final List<AppNote> notes = <AppNote>[note, ..._progress.notes];
    _commit(
      _progress.copyWith(
        notes: notes.length > 60 ? notes.sublist(0, 60) : notes,
      ),
    );
  }

  /// True when a reminder was already recorded today.
  bool hasReminderToday() {
    final DateTime now = DateTime.now();
    return _progress.notes.any((AppNote note) {
      if (note.kind != AppNote.reminder) {
        return false;
      }
      return note.ts.year == now.year &&
          note.ts.month == now.month &&
          note.ts.day == now.day;
    });
  }

  void markNotesRead() {
    if (!hasUnread) {
      return;
    }
    _commit(
      _progress.copyWith(
        notes: _progress.notes
            .map((AppNote note) => note.read ? note : note.copyWith(read: true))
            .toList(),
      ),
    );
  }

  void clearNotes() {
    if (_progress.notes.isEmpty) {
      return;
    }
    _commit(_progress.copyWith(notes: <AppNote>[]));
  }

  void setNotificationSwitch(String key, bool value) {
    switch (key) {
      case 'notifyTasks':
        _commit(_progress.copyWith(notifyTasks: value));
        break;
      case 'notifyRewards':
        _commit(_progress.copyWith(notifyRewards: value));
        break;
      case 'notifyReminders':
        _commit(_progress.copyWith(notifyReminders: value));
        break;
    }
  }

  void setDifficulty(String value) {
    _commit(_progress.copyWith(difficulty: value));
  }

  /// Stores a new profile photo on the device.
  void setAvatar(Uint8List bytes) {
    _avatarBytes = bytes;
    _avatar = base64Encode(bytes);
    _prefs?.setString(_avatarKey, _avatar);
    notifyListeners();
  }
}

/// Makes the [AppState] reachable from every screen.
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
    : super(notifier: state);

  static AppState of(BuildContext context) {
    final AppScope? scope = context
        .dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope is missing above this widget');
    return scope!.notifier!;
  }
}
