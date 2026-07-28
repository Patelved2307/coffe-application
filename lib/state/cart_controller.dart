import '../data/products.dart';
import '../models/product.dart';

class CartLine {
  const CartLine({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  double get lineTotal => product.price * quantity;
}

class CartController {
  final Map<String, int> _quantities = {};

  Map<String, int> get quantities => Map.unmodifiable(_quantities);

  List<CartLine> get lines => _quantities.entries.map((entry) {
        final product = products.firstWhere((item) => item.id == entry.key);
        return CartLine(product: product, quantity: entry.value);
      }).toList();

  bool get isEmpty => _quantities.isEmpty;

  int get itemCount => _quantities.values.fold(0, (total, count) => total + count);

  int get estimatedPrepMinutes {
    if (_quantities.isEmpty) return 0;
    final longestItem = lines
        .map((line) => line.product.prepMinutes)
        .reduce((value, element) => value > element ? value : element);
    return longestItem + itemCount * 2;
  }

  double get subtotal => lines.fold(0, (total, line) => total + line.lineTotal);

  double get serviceFee => isEmpty ? 0 : 1.25;

  double deliveryFee({required bool delivery}) => delivery && !isEmpty ? 2.50 : 0;

  double total({required bool delivery}) => subtotal + serviceFee + deliveryFee(delivery: delivery);

  void add(Product product) => _quantities[product.id] = (_quantities[product.id] ?? 0) + 1;

  void changeQuantity(String productId, int delta) {
    final nextQuantity = (_quantities[productId] ?? 0) + delta;
    if (nextQuantity <= 0) {
      _quantities.remove(productId);
    } else {
      _quantities[productId] = nextQuantity;
    }
  }

  void clear() => _quantities.clear();
}
