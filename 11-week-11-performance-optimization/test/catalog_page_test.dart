import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week11_performance_optimization/data/catalog_repository.dart';
import 'package:week11_performance_optimization/models/catalog_item.dart';
import 'package:week11_performance_optimization/screens/catalog_page.dart';

void main() {
  testWidgets('loads the first page lazily and paginates while scrolling', (
    tester,
  ) async {
    final repository = CatalogRepository(
      pageSize: 20,
      items: List.generate(
        40,
        (index) => CatalogItem(
          id: index + 1,
          name: 'Item ${index + 1}',
          category: 'Demo',
          price: 1000,
          description: 'Test item',
        ),
      ),
    );

    await tester.pumpWidget(
      MaterialApp(home: CatalogPage(repository: repository)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Item 1'), findsOneWidget);
    expect(find.text('Item 20'), findsNothing);

    await tester.drag(find.byType(ListView), const Offset(0, -1600));
    await tester.pumpAndSettle();

    expect(find.text('Item 21'), findsOneWidget);
  });
}
