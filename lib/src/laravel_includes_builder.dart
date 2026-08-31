import 'laravel_query_params.dart';

final class LaravelIncludesBuilder {
  const LaravelIncludesBuilder([this._includes = const <String>[]]);

  final List<String> _includes;

  LaravelIncludesBuilder add(String include) {
    return LaravelIncludesBuilder(<String>[
      ..._includes,
      include,
    ]);
  }

  LaravelIncludesBuilder addAll(Iterable<String> includes) {
    return LaravelIncludesBuilder(<String>[
      ..._includes,
      ...includes,
    ]);
  }

  Map<String, Object> build({String key = 'include'}) {
    final normalizedIncludes = _normalizeIncludes(_includes);
    return LaravelQueryParams.compact(<String, LaravelQueryValue>{
      key: normalizedIncludes.isEmpty ? null : normalizedIncludes.join(','),
    });
  }

  static Map<String, Object> buildQuery(
    Iterable<String> includes, {
    String key = 'include',
  }) {
    return LaravelIncludesBuilder(includes.toList(growable: false)).build(
      key: key,
    );
  }

  static List<String> _normalizeIncludes(Iterable<String> includes) {
    final result = <String>[];
    final seen = <String>{};

    for (final include in includes) {
      final normalized = include.trim();
      if (normalized.isEmpty || !seen.add(normalized)) {
        continue;
      }

      result.add(normalized);
    }

    return result;
  }
}
