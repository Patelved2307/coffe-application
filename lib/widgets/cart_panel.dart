import 'package:flutter/material.dart';

import '../state/cart_controller.dart';

class CartPanel extends StatelessWidget {
  const CartPanel({
    super.key,
    required this.cart,
    required this.delivery,
    required this.onDeliveryChanged,
    required this.onQuantityChanged,
    required this.onCheckout,
  });

  final CartController cart;
  final bool delivery;
  final ValueChanged<bool> onDeliveryChanged;
  final void Function(String productId, int delta) onQuantityChanged;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final deliveryFee = cart.deliveryFee(delivery: delivery);
    final total = cart.total(delivery: delivery);

    return Container(
      margin: const EdgeInsets.all(24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withOpacity(.08),
            blurRadius: 30,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Your Order',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          if (!cart.isEmpty) ...[
            const SizedBox(height: 4),
            Text('Estimated ready time: ${cart.estimatedPrepMinutes} minutes'),
          ],
          const SizedBox(height: 12),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(
                value: true,
                label: Text('Delivery'),
                icon: Icon(Icons.delivery_dining),
              ),
              ButtonSegment(
                value: false,
                label: Text('Pickup'),
                icon: Icon(Icons.storefront),
              ),
            ],
            selected: {delivery},
            onSelectionChanged: (selection) => onDeliveryChanged(selection.first),
          ),
          const SizedBox(height: 16),
          if (cart.lines.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Center(child: Text('Add products to start your order.')),
            )
          else
            ...cart.lines.map(
              (line) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Text(line.product.emoji, style: const TextStyle(fontSize: 28)),
                title: Text(line.product.name),
                subtitle: Text('\$${line.product.price.toStringAsFixed(2)} each'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Remove one ${line.product.name}',
                      onPressed: () => onQuantityChanged(line.product.id, -1),
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('${line.quantity}'),
                    IconButton(
                      tooltip: 'Add one ${line.product.name}',
                      onPressed: () => onQuantityChanged(line.product.id, 1),
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
              ),
            ),
          const Divider(height: 28),
          _PriceRow(label: 'Subtotal', value: cart.subtotal),
          _PriceRow(label: 'Service fee', value: cart.serviceFee),
          _PriceRow(label: 'Delivery', value: deliveryFee),
          const SizedBox(height: 8),
          _PriceRow(label: 'Total', value: total, emphasized: true),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: cart.isEmpty ? null : onCheckout,
              child: const Text('Checkout'),
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final double value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final style = emphasized
        ? Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            )
        : Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(label, style: style),
          const Spacer(),
          Text('\$${value.toStringAsFixed(2)}', style: style),
        ],
      ),
    );
  }
}
