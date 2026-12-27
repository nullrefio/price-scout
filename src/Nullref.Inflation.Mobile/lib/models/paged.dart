/// A page of a paged list, in the platform's `PaginatedResponseModel` shape.
class Paged<T> {
  const Paged({required this.items, required this.hasMore});

  final List<T> items;
  final bool hasMore;

  factory Paged.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) item, {
    required int pageNumber,
    required int pageSize,
  }) {
    final items = (json['items'] as List)
        .map((e) => item(e as Map<String, dynamic>))
        .toList();
    final totalPages = (json['totalPages'] as num?)?.toInt();
    return Paged(
      items: items,
      // Without a page count, a full page means there may be another.
      hasMore: totalPages != null
          ? pageNumber < totalPages
          : items.length >= pageSize,
    );
  }
}
