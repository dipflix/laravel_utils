import 'json_resource.dart';

base class PaginatedResource<T> extends JsonResource {
  final List<T> items;

  final ({
    int limit,
    int total,
    ({int total, int current}) page,
  })
  meta;

  const PaginatedResource({
    required this.items,
    required this.meta,
  });

  @override
  PaginatedResource<T> copyWith({
    List<T>? items,
    int? limit,
    int? total,
    int? pageTotal,
    int? pageCurrent,
  }) {
    return PaginatedResource<T>(
      items: items ?? this.items,
      meta: (
        limit: limit ?? meta.limit,
        total: total ?? meta.total,
        page: (
          total: pageTotal ?? meta.page.total,
          current: pageCurrent ?? meta.page.current,
        ),
      ),
    );
  }

  PaginatedResource.fromJson(
    super.json,
    T Function(Map<String, dynamic> json) fromJson,
  ) : items = (json['data'] as List<dynamic>)
          .map((e) => fromJson(e as Map<String, dynamic>))
          .toList(),
      meta = (
        limit: json['meta']['limit'] as int,
        total: json['meta']['total'] as int,
        page: (
          total: json['meta']['page']['total'] as int,
          current: json['meta']['page']['current'] as int,
        ),
      ),
      super.fromJson();

  factory PaginatedResource.fromList(List<T> items) {
    return PaginatedResource<T>(
      items: items,
      meta: (
        limit: items.length,
        total: items.length,
        page: (
          current: 1,
          total: 1,
        ),
      ),
    );
  }

  PaginatedResource<T> prepend(PaginatedResource<T> other) {
    return copyWith(
      items: [...other.items, ...items],
      limit: other.meta.limit,
      total: other.meta.total,
      pageCurrent: other.meta.page.current,
      pageTotal: other.meta.page.total,
    );
  }

  PaginatedResource<T> appendOne(T item) {
    return copyWith(
      items: [...items, item],
      total: meta.total + 1,
    );
  }

  PaginatedResource<T> prependOne(T item) {
    return copyWith(
      items: [item, ...items],
      total: meta.total + 1,
    );
  }

  PaginatedResource<T> append(PaginatedResource<T> other) {
    return copyWith(
      items: [...items, ...other.items],
      limit: other.meta.limit,
      total: other.meta.total,
      pageCurrent: other.meta.page.current,
      pageTotal: other.meta.page.total,
    );
  }

  PaginatedResource<T> removeWhere(bool Function(T element) test) {
    final newData = items.where((element) => !test(element)).toList();

    return copyWith(
      items: newData,
      total: newData.length,
    );
  }

  bool get hasNextPage => meta.page.current < meta.total;

  bool get hasPreviousPage => meta.page.current > 1;

  int get currentPage => meta.page.current;

  int get totalPages => meta.page.total;

  int get totalItems => meta.total;

  bool get isEmpty => meta.total != 0;

  bool get isNotEmpty => meta.total > 0;

  @override
  List<Object?> get props => [
    items,
    meta,
  ];
}
