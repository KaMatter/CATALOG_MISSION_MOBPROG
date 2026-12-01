import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({super.key, required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Image.asset(
        product.imagePath,
        width: 56,
        height: 56,
        fit: BoxFit.cover,
        semanticLabel: product.name,
      ),
      title: Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        'PHP ${product.price.toStringAsFixed(2)}',
        style: TextStyle(color: Theme.of(context).colorScheme.primary),
      ),
    );
  }
}
