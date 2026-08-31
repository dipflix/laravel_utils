import 'package:equatable/equatable.dart';

import '../laravel_utils.dart';

typedef JsonDecoder<T> = T Function(JsonMap json);

final class LaravelEnvelope extends Equatable {
  const LaravelEnvelope({
    required this.payload,
    this.meta,
    this.links,
    this.additional = const <String, dynamic>{},
  });

  final Object? payload;
  final JsonMap? meta;
  final JsonMap? links;
  final JsonMap additional;

  factory LaravelEnvelope.fromData(
    dynamic data, {
    String? wrapKey = 'data',
  }) {
    if (data is! Map) {
      throw ArgumentError.value(
        data,
        'data',
        'LaravelEnvelope expects a top-level JSON object.',
      );
    }

    return LaravelEnvelope.fromJson(
      Map<String, dynamic>.from(data),
      wrapKey: wrapKey,
    );
  }

  factory LaravelEnvelope.fromJson(
    JsonMap json, {
    String? wrapKey = 'data',
  }) {
    final payload = wrapKey != null && json.containsKey(wrapKey)
        ? json[wrapKey]
        : json;

    final additional = Map<String, dynamic>.from(json)
      ..remove(wrapKey)
      ..remove('meta')
      ..remove('links');

    return LaravelEnvelope(
      payload: payload,
      meta: json['meta'] is Map
          ? Map<String, dynamic>.from(json['meta'])
          : null,
      links: json['links'] is Map
          ? Map<String, dynamic>.from(json['links'])
          : null,
      additional: additional,
    );
  }

  T decodeOne<T>(JsonDecoder<T> decoder) {
    if (payload is! Map) {
      throw StateError('LaravelEnvelope payload is not a JSON object.');
    }

    return decoder(Map<String, dynamic>.from(payload as Map));
  }

  List<T> decodeList<T>(JsonDecoder<T> decoder) {
    if (payload == null) {
      return <T>[];
    }

    if (payload is! List) {
      throw StateError('LaravelEnvelope payload is not a JSON list.');
    }

    final list = payload as List<dynamic>? ?? const <dynamic>[];
    return list
        .whereType<Map>()
        .map((item) => decoder(Map<String, dynamic>.from(item)))
        .toList();
  }

  @override
  List<Object?> get props => [payload, meta, links, additional];
}
