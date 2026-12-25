/// Format seconds into MM:SS display string.
String formatTimer(int totalSeconds) {
  final minutes = totalSeconds ~/ 60;
  final seconds = totalSeconds % 60;
  return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
}

/// Format duration into human-readable string.
/// e.g., "2 min", "1 hr 30 min", "45 sec"
String formatDuration(int totalSeconds) {
  if (totalSeconds < 60) {
    return '$totalSeconds sec';
  }
  final minutes = totalSeconds ~/ 60;
  final remainingSeconds = totalSeconds % 60;
  if (minutes < 60) {
    if (remainingSeconds == 0) return '$minutes min';
    return '$minutes min $remainingSeconds sec';
  }
  final hours = minutes ~/ 60;
  final remainingMinutes = minutes % 60;
  if (remainingMinutes == 0) return '$hours hr';
  return '$hours hr $remainingMinutes min';
}

/// Format a DateTime to a relative "time ago" string.
String timeAgo(DateTime dateTime) {
  final now = DateTime.now();
  final difference = now.difference(dateTime);

  if (difference.inSeconds < 60) return 'Just now';
  if (difference.inMinutes < 60) {
    final m = difference.inMinutes;
    return '$m ${m == 1 ? 'minute' : 'minutes'} ago';
  }
  if (difference.inHours < 24) {
    final h = difference.inHours;
    return '$h ${h == 1 ? 'hour' : 'hours'} ago';
  }
  if (difference.inDays < 7) {
    final d = difference.inDays;
    return '$d ${d == 1 ? 'day' : 'days'} ago';
  }
  return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
}
