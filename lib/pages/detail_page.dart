import 'package:flutter/material.dart';
import '../models/product.dart'; // the Product class

// This page needs its own state (the quantity), so it's a StatefulWidget.
class DetailPage extends StatefulWidget {
  final Product product;                    // the product being shown
  final void Function(Product, int) onAdd;  // function from HomeShell

  const DetailPage({super.key, required this.product, required this.onAdd});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  int qty = 1; // the quantity the user picks, starts at 1

  @override
  Widget build(BuildContext context) {
    // "widget.product" reaches the product passed into DetailPage above.
    final p = widget.product;

    return Scaffold(
      // A new page gets its own Scaffold. The AppBar adds a back arrow
      // automatically because we opened this page with Navigator.push.
      appBar: AppBar(title: const Text('Details')),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // align left
          children: [
            // Big emoji in the middle
            Center(child: Text(p.emoji, style: const TextStyle(fontSize: 110))),

            // Theme.of(context) uses the app's built-in text styles.
            Text(p.name, style: Theme.of(context).textTheme.headlineMedium),
            Text('\$${p.price.toStringAsFixed(0)}',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(p.desc),
            const SizedBox(height: 16),

            // Quantity row: label on the left, - 1 + on the right
            Row(
              children: [
                const Text('Quantity'),
                const Spacer(), // pushes the buttons to the far right
                IconButton(
                  icon: const Icon(Icons.remove),
                  // qty can't go below 1
                  onPressed: () => setState(() => qty = qty > 1 ? qty - 1 : 1),
                ),
                Text('$qty'),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => setState(() => qty++),
                ),
              ],
            ),

            const Spacer(), // pushes the button to the bottom of the screen

            // Full-width Add to cart button
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  widget.onAdd(p, qty); // update the cart in HomeShell
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Added to cart')),
                  );
                  Navigator.pop(context); // go back to the shop page
                },
                child: Text(
                  'Add to cart · \$${(p.price * qty).toStringAsFixed(0)}',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}