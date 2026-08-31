import 'package:flutter/foundation.dart';

abstract interface class LaravelValidationException implements Exception {
  String get message;

  Map<String, dynamic> get errors;

  Map<String, String> get formattedErrors;

  factory LaravelValidationException({
    required String message,
    required Map<String, dynamic> errors,
  }) => _LaravelValidationException(message, errors);

  factory LaravelValidationException.fromJson(Map<String, dynamic> json) {
    return LaravelValidationException(
      message: json['message'],
      errors: json['errors'],
    );
  }
}

class _LaravelValidationException implements LaravelValidationException {
  @override
  final String message;
  @override
  final Map<String, dynamic> errors;

  const _LaravelValidationException(this.message, this.errors);

  @override
  String toString() {
    return message;
  }

  @override
  Map<String, String> get formattedErrors =>
      errors.map((k, v) => MapEntry(k, (v is List ? v.first : v).toString()));
}
