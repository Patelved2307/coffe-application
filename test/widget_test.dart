import 'package:coffe_application/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('customer can add a coffee product to cart', (tester) async {
    await tester.pumpWidget(const CoffeeShopApp());

    expect(find.text('Brew & Bean'), findsOneWidget);
    expect(find.text('Classic Espresso'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Add').first);
    await tester.pump();

    expect(find.text('Your Order'), findsOneWidget);
    expect(find.text('1'), findsWidgets);
    expect(find.widgetWithText(FilledButton, 'Checkout'), findsOneWidget);
  });
}
