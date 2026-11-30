class CatalogItem {
  const CatalogItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
  });

  final int id;
  final String name;
  final String category;
  final int price;
  final String description;
}
