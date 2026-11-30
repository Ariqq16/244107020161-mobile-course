import 'package:flutter/material.dart';

import '../models/catalog_item.dart';

class CatalogItemTile extends StatelessWidget {
  const CatalogItemTile({super.key, required this.item});

  final CatalogItem item;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          child: Text('${item.id}', semanticsLabel: 'Nomor ${item.id}'),
        ),
        title: Text(item.name),
        subtitle: Text('${item.category} · ${item.description}'),
        trailing: Text(
          'Rp ${item.price}',
          style: Theme.of(context).textTheme.labelLarge,
        ),
      ),
    );
  }
}
