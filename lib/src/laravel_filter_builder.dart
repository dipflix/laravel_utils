import 'laravel_query_params.dart';

typedef LaravelFilterValue = Object?;

final class LaravelFilterBuilder {
  const LaravelFilterBuilder([this._filters = const <String, LaravelFilterValue>{}]);

  final Map<String, LaravelFilterValue> _filters;

  LaravelFilterBuilder add(String key, LaravelFilterValue value) {
    return LaravelFilterBuilder(<String, LaravelFilterValue>{
      ..._filters,
      key: value,
    });
  }

  LaravelFilterBuilder addAll(Map<String, LaravelFilterValue> filters) {
    return LaravelFilterBuilder(<String, LaravelFilterValue>{
      ..._filters,
      ...filters,
    });
  }

  LaravelFilterBuilder remove(String key) {
    final nextFilters = <String, LaravelFilterValue>{..._filters}..remove(key);
    return LaravelFilterBuilder(nextFilters);
  }

  Map<String, Object> build({
    bool includePlainKeys = false,
    bool collapseSingleValue = true,
  }) {
    final query = <String, LaravelQueryValue>{};

    for (final entry in _filters.entries) {
      final normalizedValue = _normalizeValue(
        entry.value,
        collapseSingleValue: collapseSingleValue,
      );
      query['filter[${entry.key}]'] = normalizedValue;

      if (includePlainKeys) {
        query[entry.key] = normalizedValue;
      }
    }

    return LaravelQueryParams.compact(query);
  }

  static Map<String, Object> buildQuery(
    Map<String, LaravelFilterValue> filters, {
    bool includePlainKeys = false,
    bool collapseSingleValue = true,
  }) {
    return LaravelFilterBuilder(filters).build(
      includePlainKeys: includePlainKeys,
      collapseSingleValue: collapseSingleValue,
    );
  }

  static Object? _normalizeValue(
    Object? value, {
    required bool collapseSingleValue,
  }) {
    if (value is Iterable && value is! String) {
      final items = value.where((item) => item != null).toList(growable: false);
      if (!collapseSingleValue || items.length != 1) {
        return items;
      }

      return items.first;
    }

    return value;
  }
}
