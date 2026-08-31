import 'package:laravel_utils/src/resources/json_resource.dart';

base class TileResource<I> extends JsonResource {
  final I id;
  final String title;

  const TileResource({
    required this.id,
    required this.title,
  });

  @override
  List<Object?> get props => [
    id,
    title,
  ];


}