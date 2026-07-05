import 'package:jiffy/jiffy.dart';

extension StringDateX on String {
  /// Converts an ISO 8601 UTC date string into a relative time string.
  /// Example: "4 hours ago", "tomorrow at 19:00", etc.
  String toRelativeTime() {
    final dateTime = DateTime.tryParse(this)?.toLocal();
    if (dateTime == null) {
      return 'Data inválida';
    }

    final jiffyDate = Jiffy.parseFromDateTime(dateTime);
    final now = Jiffy.now();

    final daysDifference = now.diff(jiffyDate, unit: Unit.day).abs();

    if (daysDifference > 7) {
      return jiffyDate.yMd;
    }

    return jiffyDate.fromNow();
  }
}
