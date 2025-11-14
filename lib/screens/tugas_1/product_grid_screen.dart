import 'package:flutter/material.dart';
import '../../models/tugas_1/product.dart';
import '../../widgets/tugas_1/product_card.dart';
import '../../widgets/modern_app_bar.dart';
import '../../utils/responsive_helper.dart';

class ProductGridScreen extends StatefulWidget {
  const ProductGridScreen({Key? key}) : super(key: key);

  @override
  State<ProductGridScreen> createState() => _ProductGridScreenState();
}

class _ProductGridScreenState extends State<ProductGridScreen> {
  // Sample product data
  final List<Product> products = [
    Product(
      id: 1,
      name: 'Smartphone Terbaru',
      price: 5999000,
      imageUrl: 'assets/images/phone.png',
      category: 'Electronics',
    ),
    Product(
      id: 2,
      name: 'Wireless Headphones',
      price: 1299000,
      imageUrl: 'assets/images/headphones.png',
      category: 'Audio',
    ),
    Product(
      id: 3,
      name: 'Smart Watch Pro',
      price: 2499000,
      imageUrl: 'assets/images/watch.png',
      category: 'Wearables',
    ),
    Product(
      id: 4,
      name: 'Tablet Gaming',
      price: 3999000,
      imageUrl: 'assets/images/tablet.png',
      category: 'Electronics',
    ),
    Product(
      id: 5,
      name: 'Powerbank 20000mAh',
      price: 349000,
      imageUrl: 'assets/images/powerbank.png',
      category: 'Accessories',
    ),
    Product(
      id: 6,
      name: 'USB-C Hub',
      price: 299000,
      imageUrl: 'assets/images/hub.png',
      category: 'Accessories',
    ),
    Product(
      id: 7,
      name: 'Laptop Performance',
      price: 12999000,
      imageUrl: 'assets/images/laptop.png',
      category: 'Computing',
    ),
    Product(
      id: 8,
      name: 'Gaming Mouse',
      price: 599000,
      imageUrl: 'assets/images/mouse.png',
      category: 'Gaming',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final spacing = ResponsiveHelper.getSpacing(context);
    final gridColumns = ResponsiveHelper.getGridColumns(context).toInt();
    final childAspectRatio = ResponsiveHelper.getChildAspectRatio(context);

    return Scaffold(
      appBar: ModernAppBar(
        title: 'Tugas 1 - Grid Produk',
      ),
      body: Padding(
        padding: EdgeInsets.all(spacing),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: gridColumns,
            childAspectRatio: childAspectRatio,
            crossAxisSpacing: spacing,
            mainAxisSpacing: spacing,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            return ProductCard(product: products[index]);
          },
        ),
      ),
    );
  }
}
