import 'dart:ui';

import 'package:equatable/equatable.dart';

import '../../laravel_utils.dart';

typedef JsonMap = Map<String, dynamic>;

abstract base class JsonResource extends Equatable {
  const JsonResource();

  // ignore: avoid_unused_constructor_parameters
  const JsonResource.fromJson(JsonMap json);

  JsonResource copyWith() {
    return this;
  }
}

extension JsonMapExtensions on JsonMap {
  String? getString(String key) => this[key]?.toString();

  int? getInt(String key) {
    final value = this[key];
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString());
  }

  double? getDouble(String key) {
    final value = this[key];
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }

  bool? getBool(String key) {
    final value = this[key];
    if (value == null) return null;
    if (value is bool) return value;
    if (value == 1 || value == '1' || value == 'true') return true;
    if (value == 0 || value == '0' || value == 'false') return false;
    return null;
  }

  DateTime? getDateTime(String key) {
    final value = this[key];
    if (value == null) return null;
    return DateTime.tryParse(value.toString());
  }

  T? getObj<T>(String key, T Function(JsonMap json) fromJson) {
    final value = this[key];
    if (value == null || value is! Map) return null;
    return fromJson(Map<String, dynamic>.from(value));
  }

  List<T>? getList<T>(String key, T Function(JsonMap json) fromJson) {
    final value = this[key];
    if (value == null || value is! List) return null;
    return value
        .whereType<Map>()
        .map((e) => fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  List<String>? getStringList(String key) {
    final value = this[key];
    if (value == null || value is! List) return null;
    return value.map((e) => e.toString()).toList();
  }

  Color? getColor(String key) {
    return ColorUtils.fromHex(getString(key));
  }

  Map<String, T>? getMap<T>(String key, T Function(dynamic value) fromValue) {
    final value = this[key];
    if (value == null || value is! Map) return null;
    return value.map((k, v) => MapEntry(k.toString(), fromValue(v)));
  }
}
