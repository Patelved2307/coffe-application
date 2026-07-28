import 'package:flutter/material.dart';

import '../data/products.dart';
import '../models/product.dart';
import '../state/cart_controller.dart';
import '../widgets/cart_panel.dart';
import '../widgets/category_filter.dart';
import '../widgets/hero_banner.dart';
import '../widgets/product_card.dart';

class StoreFrontPage extends StatefulWidget {
  const StoreFrontPage({super.key});

  @override
  State<StoreFrontPage> createState() => _StoreFrontPageState();
}

class _StoreFrontPageState extends State<StoreFrontPage> {
  final CartController _cart = CartController();
  ProductCategory? _selectedCategory;
  String _query = '';
  bool _delivery = true;

  List<Product> get _visibleProducts {
    return products.where((product) {
      final matchesCategory =
          _selectedCategory == null || product.category == _selectedCategory;
      final query = _query.trim().toLowerCase();
      final matchesQuery = query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.description.toLowerCase().contains(query) ||
          product.category.label.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _addToCart(Product product) {
    setState(() => _cart.add(product));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} added to cart'),
        duration: const Duration(milliseconds: 900),
      ),
    );
  }

  void _checkout() {
    if (_cart.isEmpty) return;
    final orderMode = _delivery ? 'delivery' : 'pickup';
    final total = _cart.total(delivery: _delivery);
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Order placed!'),
        content: Text(
          'Thanks for ordering from Brew & Bean. Your $orderMode total is '
          '\$${total.toStringAsFixed(2)} and your order will be ready in '
          '${_cart.estimatedPrepMinutes} minutes.',
        ),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(_cart.clear);
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Brew & Bean'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Badge(
              label: Text('${_cart.itemCount}'),
              isLabelVisible: _cart.itemCount > 0,
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 960;
          final catalog = _CatalogView(
            products: _visibleProducts,
            selectedCategory: _selectedCategory,
            onCategorySelected: (category) {
              setState(() => _selectedCategory = category);
            },
            onSearchChanged: (value) => setState(() => _query = value),
            onAddToCart: _addToCart,
          );
          final cart = CartPanel(
            cart: _cart,
            delivery: _delivery,
            onDeliveryChanged: (value) => setState(() => _delivery = value),
            onQuantityChanged: (productId, delta) {
              setState(() => _cart.changeQuantity(productId, delta));
            },
            onCheckout: _checkout,
          );

          if (wide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: catalog),
                SizedBox(width: 360, child: cart),
              ],
            );
          }

          return ListView(
            padding: EdgeInsets.zero,
            children: [catalog, cart],
          );
        },
      ),
    );
  }
}

class _CatalogView extends StatelessWidget {
  const _CatalogView({
    required this.products,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onSearchChanged,
    required this.onAddToCart,
  });

  final List<Product> products;
  final ProductCategory? selectedCategory;
  final ValueChanged<ProductCategory?> onCategorySelected;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<Product> onAddToCart;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      shrinkWrap: true,
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeroBanner(),
                const SizedBox(height: 20),
                TextField(
                  onChanged: onSearchChanged,
                  decoration: InputDecoration(
                    hintText: 'Search coffee, shakes, drinks, snacks...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                CategoryFilter(
                  selectedCategory: selectedCategory,
                  onCategorySelected: onCategorySelected,
                ),
              ],
            ),
          ),
        ),
        if (products.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text('No products found. Try another search.')),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 290,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: .76,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return ProductCard(
                  product: products[index],
                  onAddToCart: () => onAddToCart(products[index]),
                );
              },
            ),
          ),
      ],
    );
  }
}
