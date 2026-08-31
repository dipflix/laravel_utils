typedef LaravelQueryValue = Object?;

final class LaravelQueryParams {
  const LaravelQueryParams._();

  static Map<String, Object> compact(Map<String, LaravelQueryValue> params) {
    return Map<String, Object>.fromEntries(
      params.entries.where(_hasValue).map(
            (entry) => MapEntry(entry.key, entry.value as Object),
          ),
    );
  }

  static bool _hasValue(MapEntry<String, LaravelQueryValue> entry) {
    final value = entry.value;

    if (value == null) {
      return false;
    }

    if (value is String) {
      return value.trim().isNotEmpty;
    }

    if (value is Iterable) {
      return value.isNotEmpty;
    }

    if (value is Map) {
      return value.isNotEmpty;
    }

    return true;
  }
}
