import 'package:flutter/material.dart';

import 'data/catalog_repository.dart';
import 'screens/catalog_page.dart';

void main() {
  runApp(const PerformanceOptimizationApp());
}

class PerformanceOptimizationApp extends StatelessWidget {
  const PerformanceOptimizationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Week 11 - Performance Optimization',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: CatalogPage(repository: CatalogRepository()),
    );
  }
}
