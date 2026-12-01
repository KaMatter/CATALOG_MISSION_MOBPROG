import 'package:flutter/material.dart';

import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/product_tile.dart';
import 'product_detail_page.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({
    super.key,
    required this.items,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final List<Product> items;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  void openDetail(BuildContext context, Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProductDetailPage(product: product)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('album catalog'),
        actions: [
          IconButton(
            onPressed: onToggleTheme,
            tooltip: isDarkMode ? 'light mode' : 'dark mode',
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth;

          // small screen
          if (screenWidth < 600) {
            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, index) => ProductTile(
                product: items[index],
                onTap: () => openDetail(context, items[index]),
              ),
            );
          }

          
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: screenWidth < 840 ? 2 : 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.72,
            ),
            itemCount: items.length,
            itemBuilder: (_, index) => ProductCard(
              product: items[index],
              onTap: () => openDetail(context, items[index]),
            ),
          );
        },
      ),
    );
  }
}
