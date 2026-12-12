import 'package:flutter/material.dart';
import '../data/products.dart'; // used to look up a product by its id

class CartPage extends StatelessWidget {
  final Map<int, int> cart;                 // productId -> quantity
  final double total;                       // total price from HomeShell
  final void Function(int, int) onChange;   // change a quantity (id, +1 or -1)
  final VoidCallback onCheckout;            // empty the cart

  const CartPage({
    super.key,
    required this.cart,
    required this.total,
    required this.onChange,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    // If nothing is in the cart, show a message and stop here.
    if (cart.isEmpty) {
      return const Center(child: Text('Your cart is empty.'));
    }

    // The ids of the products in the cart, as a list: [1, 4]
    final ids = cart.keys.toList();

    return Column(
      children: [
        // Expanded makes the list fill all the space above the total.
        Expanded(
          child: ListView.builder(
            itemCount: ids.length,
            itemBuilder: (context, i) {
              // Find the full product using its id.
              final p = products.firstWhere((x) => x.id == ids[i]);

              // ListTile = a ready-made row: icon, title, subtitle, buttons.
              return ListTile(
                leading: Text(p.emoji, style: const TextStyle(fontSize: 32)),
                title: Text(p.name),
                subtitle: Text('\$${p.price.toStringAsFixed(0)} each'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min, // keep the row small
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () => onChange(p.id, -1),
                    ),
                    Text('${cart[p.id]}'), // current quantity
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () => onChange(p.id, 1),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        // Total and checkout button at the bottom
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '\$${total.toStringAsFixed(0)}',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: onCheckout,
                  child: const Text('Check out'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}