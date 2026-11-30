import '../models/catalog_item.dart';

class CatalogRepository {
  CatalogRepository({List<CatalogItem>? items, this.pageSize = 24})
    : _items = List.unmodifiable(items ?? _createCatalog()) {
    if (pageSize <= 0) {
      throw ArgumentError.value(pageSize, 'pageSize', 'Must be greater than 0');
    }
  }

  final List<CatalogItem> _items;
  final int pageSize;
  final Map<int, List<CatalogItem>> _pageCache = {};

  Future<List<CatalogItem>> fetchPage(int page) async {
    if (page < 1) {
      throw ArgumentError.value(page, 'page', 'Pages start at 1');
    }

    final cachedPage = _pageCache[page];
    if (cachedPage != null) return cachedPage;

    final start = (page - 1) * pageSize;
    if (start >= _items.length) return const [];

    final end = (start + pageSize).clamp(0, _items.length);
    final result = List<CatalogItem>.unmodifiable(_items.sublist(start, end));
    _pageCache[page] = result;
    return result;
  }

  static List<CatalogItem> _createCatalog() {
    const categories = ['Audio', 'Accessories', 'Computing', 'Mobile'];
    return List.generate(
      240,
      (index) => CatalogItem(
        id: index + 1,
        name: 'Item ${index + 1}',
        category: categories[index % categories.length],
        price: 25000 + (index * 1750 % 475000),
        description:
            'Katalog contoh untuk demonstrasi lazy loading dan pagination.',
      ),
      growable: false,
    );
  }
}
