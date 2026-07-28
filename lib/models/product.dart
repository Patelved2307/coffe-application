enum ProductCategory { coffee, shakes, drinks, bakery, snacks }

extension ProductCategoryLabel on ProductCategory {
  String get label => switch (this) {
        ProductCategory.coffee => 'Coffee',
        ProductCategory.shakes => 'Shakes',
        ProductCategory.drinks => 'Drinks',
        ProductCategory.bakery => 'Bakery',
        ProductCategory.snacks => 'Snacks',
      };
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    required this.emoji,
    required this.rating,
    required this.prepMinutes,
    this.isFeatured = false,
  });

  final String id;
  final String name;
  final String description;
  final ProductCategory category;
  final double price;
  final String emoji;
  final double rating;
  final int prepMinutes;
  final bool isFeatured;
}
