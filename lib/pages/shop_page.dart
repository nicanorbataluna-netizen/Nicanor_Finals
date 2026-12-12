import 'package:flutter/material.dart';
import '../data/products.dart';   // the product list
import '../models/product.dart';  // the Product class
import 'detail_page.dart';        // page 2 (you'll make it next)

// StatelessWidget = a widget that never changes by itself.
// This page only displays products, so it doesn't need its own state.
class ShopPage extends StatelessWidget {
  // A function passed in from HomeShell. We call it to add items to the cart.
  // It takes a Product and a quantity.
  final void Function(Product, int) onAdd;

  const ShopPage({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    // GridView.builder builds the grid one card at a time from the list.
    return GridView.builder(
      padding: const EdgeInsets.all(12), // space around the whole grid

      // Grid layout settings
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,       // 2 cards per row
        crossAxisSpacing: 12,    // horizontal gap between cards
        mainAxisSpacing: 12,     // vertical gap between cards
        childAspectRatio: 0.85,  // card shape (width / height)
      ),

      itemCount: products.length, // how many cards to build

      // itemBuilder runs once for each product. "i" is its position.
      itemBuilder: (context, i) {
        final p = products[i];

        return Card(
          // InkWell makes the card tappable with a ripple effect.
          child: InkWell(
            onTap: () => Navigator.push(
              context,
              // Navigator.push opens a new page on top of this one.
              MaterialPageRoute(
                builder: (_) => DetailPage(product: p, onAdd: onAdd),
              ),
            ),

            // Column stacks the card's content from top to bottom.
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(p.emoji, style: const TextStyle(fontSize: 48)),
                const SizedBox(height: 8), // small vertical gap
                Text(
                  p.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('\$${p.price.toStringAsFixed(0)}'),
              ],
            ),
          ),
        );
      },
    );
  }
}