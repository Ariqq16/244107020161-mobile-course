import 'package:flutter_test/flutter_test.dart';
import 'package:week11_performance_optimization/data/catalog_repository.dart';
import 'package:week11_performance_optimization/models/catalog_item.dart';

void main() {
  group('CatalogRepository', () {
    test('returns items in pages and caches fetched pages', () async {
      final repository = CatalogRepository(
        pageSize: 2,
        items: const [
          CatalogItem(
            id: 1,
            name: 'One',
            category: 'Audio',
            price: 100,
            description: 'First',
          ),
          CatalogItem(
            id: 2,
            name: 'Two',
            category: 'Mobile',
            price: 200,
            description: 'Second',
          ),
          CatalogItem(
            id: 3,
            name: 'Three',
            category: 'Computing',
            price: 300,
            description: 'Third',
          ),
        ],
      );

      final firstPage = await repository.fetchPage(1);
      final secondPage = await repository.fetchPage(2);

      expect(firstPage.map((item) => item.id), [1, 2]);
      expect(secondPage.map((item) => item.id), [3]);
      expect(await repository.fetchPage(1), same(firstPage));
      expect(await repository.fetchPage(3), isEmpty);
    });

    test('rejects invalid page numbers', () async {
      final repository = CatalogRepository();

      await expectLater(repository.fetchPage(0), throwsArgumentError);
    });
  });
}
