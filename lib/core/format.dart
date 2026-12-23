/// Turns a timestamp into the short Arabic wording used by the app.
String timeAgo(DateTime ts, {DateTime? now}) {
  final DateTime reference = now ?? DateTime.now();
  int minutes = reference.difference(ts).inMinutes;
  if (minutes < 0) {
    minutes = 0;
  }
  if (minutes < 1) {
    return 'الآن';
  }
  if (minutes < 60) {
    return 'منذ $minutes دقيقة';
  }
  final int hours = minutes ~/ 60;
  if (hours < 24) {
    return 'منذ $hours ساعة';
  }
  final int days = hours ~/ 24;
  return days == 1 ? 'منذ يوم' : 'منذ $days أيام';
}
