import 'package:coffe_application/data/products.dart';
import 'package:coffe_application/state/cart_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('cart totals include service and delivery fees', () {
    final cart = CartController()..add(products.first);

    expect(cart.itemCount, 1);
    expect(cart.subtotal, products.first.price);
    expect(cart.serviceFee, 1.25);
    expect(cart.deliveryFee(delivery: true), 2.50);
    expect(cart.deliveryFee(delivery: false), 0);
  });
}
