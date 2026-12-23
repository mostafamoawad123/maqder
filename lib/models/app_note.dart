/// One entry of the notifications list.
class AppNote {
  const AppNote({
    required this.id,
    required this.ts,
    required this.title,
    required this.body,
    required this.kind,
    required this.read,
  });

  /// Kinds of note the app records.
  static const String task = 'task';
  static const String points = 'points';
  static const String reminder = 'reminder';
  static const String account = 'account';

  final String id;
  final DateTime ts;
  final String title;
  final String body;
  final String kind;
  final bool read;

  AppNote copyWith({bool? read}) {
    return AppNote(
      id: id,
      ts: ts,
      title: title,
      body: body,
      kind: kind,
      read: read ?? this.read,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'ts': ts.millisecondsSinceEpoch,
      'title': title,
      'body': body,
      'kind': kind,
      'read': read,
    };
  }

  static AppNote fromJson(Map<String, dynamic> json) {
    return AppNote(
      id: (json['id'] ?? '') as String,
      ts: DateTime.fromMillisecondsSinceEpoch((json['ts'] ?? 0) as int),
      title: (json['title'] ?? '') as String,
      body: (json['body'] ?? '') as String,
      kind: (json['kind'] ?? AppNote.task) as String,
      read: (json['read'] ?? false) as bool,
    );
  }
}
