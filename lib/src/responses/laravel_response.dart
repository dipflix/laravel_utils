import 'package:laravel_utils/laravel_utils.dart';

base class LaravelResponse<T> extends JsonResource {
  final T data;

  const LaravelResponse({
    required this.data,
  });

  LaravelResponse.fromJson(
    super.json,
    T Function(JsonMap data) fromJson,
  ) : assert(json.containsKey('data')),
      data = json.getObj('data', fromJson)!,
      super.fromJson();

  @override
  List<Object?> get props => [data];
}

base class LaravelListResponse<T> extends JsonResource {
  final List<T> data;

  const LaravelListResponse({
    required this.data,
  });

  LaravelListResponse.fromJson(
    super.json,
    T Function(JsonMap data) fromJson,
  ) : assert(json.containsKey('data')),
      data = json.getList('data', fromJson) ?? <T>[],
      super.fromJson();

  @override
  List<Object?> get props => [data];
}
