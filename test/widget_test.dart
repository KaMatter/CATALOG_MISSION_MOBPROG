import 'package:catalog_app/main.dart';
import 'package:catalog_app/widgets/product_card.dart';
import 'package:catalog_app/widgets/product_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Catalog switches layout at 600 and 840 px', (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    await tester.pumpWidget(const MyApp());
    expect(find.byType(ProductTile), findsWidgets);

    await tester.binding.setSurfaceSize(const Size(700, 800));
    await tester.pumpAndSettle();
    expect(find.byType(ProductCard), findsWidgets);

    await tester.binding.setSurfaceSize(const Size(1000, 800));
    await tester.pumpAndSettle();
    expect(find.text('PHP 125000.00'), findsOneWidget);

    await tester.binding.setSurfaceSize(null);
  });
}
