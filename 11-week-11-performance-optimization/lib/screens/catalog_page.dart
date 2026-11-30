import 'package:flutter/material.dart';

import '../data/catalog_repository.dart';
import '../models/catalog_item.dart';
import '../widgets/catalog_item_tile.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key, required this.repository});

  final CatalogRepository repository;

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  final _scrollController = ScrollController();
  final List<CatalogItem> _items = [];
  var _nextPage = 1;
  var _isLoading = false;
  var _hasMore = true;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _loadNextPage();
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.extentAfter < 300) {
      _loadNextPage();
    }
  }

  Future<void> _loadNextPage() async {
    if (_isLoading || !_hasMore) return;
    setState(() {
      _isLoading = true;
      _loadError = null;
    });

    try {
      final page = await widget.repository.fetchPage(_nextPage);
      if (!mounted) return;
      setState(() {
        _items.addAll(page);
        _nextPage++;
        _hasMore = page.length == widget.repository.pageSize;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _loadError = error);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _refresh() async {
    if (_isLoading) return;
    setState(() {
      _items.clear();
      _nextPage = 1;
      _hasMore = true;
      _loadError = null;
    });
    await _loadNextPage();
  }

  @override
  Widget build(BuildContext context) {
    final showFooter = _isLoading || _loadError != null || _hasMore;
    final showEmptyState = !_isLoading && _items.isEmpty && _loadError == null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Performance Catalog'),
        actions: [
          IconButton(
            tooltip: 'Muat ulang',
            onPressed: _isLoading ? null : _refresh,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView.builder(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: _items.length + (showFooter || showEmptyState ? 1 : 0),
          itemBuilder: (context, index) {
            if (index < _items.length) {
              return CatalogItemTile(item: _items[index]);
            }
            if (showEmptyState) {
              return const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: Text('Tidak ada item untuk ditampilkan.')),
              );
            }
            if (_loadError != null) {
              return Center(
                child: TextButton.icon(
                  onPressed: _loadNextPage,
                  icon: const Icon(Icons.refresh),
                  label: Text('Gagal memuat: $_loadError. Coba lagi'),
                ),
              );
            }
            if (_isLoading) {
              return const Padding(
                padding: EdgeInsets.all(20),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
