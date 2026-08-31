final class LaravelDateTimeParser {
  const LaravelDateTimeParser._();

  static DateTime? parse(dynamic value, {bool toLocal = false}) {
    if (value is DateTime) {
      return toLocal ? value.toLocal() : value;
    }

    if (value is String) {
      final normalized = value.trim();
      if (normalized.isEmpty) {
        return null;
      }

      final parsed = DateTime.tryParse(normalized);
      if (parsed == null) {
        return null;
      }

      return toLocal ? parsed.toLocal() : parsed;
    }

    if (value is num) {
      return fromTimestamp(value, toLocal: toLocal);
    }

    return null;
  }

  static DateTime? fromTimestamp(num? value, {bool toLocal = false}) {
    if (value == null) {
      return null;
    }

    final timestamp = value.toInt();
    if (timestamp <= 0) {
      return null;
    }

    final milliseconds = timestamp > 9999999999
        ? timestamp
        : timestamp * 1000;
    final dateTime = DateTime.fromMillisecondsSinceEpoch(
      milliseconds,
      isUtc: true,
    );

    return toLocal ? dateTime.toLocal() : dateTime;
  }

  static String toApiString(DateTime value, {bool utc = true}) {
    final normalized = utc ? value.toUtc() : value;
    return normalized.toIso8601String();
  }

  static String toDateString(DateTime value, {bool utc = false}) {
    final normalized = utc ? value.toUtc() : value;
    final year = normalized.year.toString().padLeft(4, '0');
    final month = normalized.month.toString().padLeft(2, '0');
    final day = normalized.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }
}
