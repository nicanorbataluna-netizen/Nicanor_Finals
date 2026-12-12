import 'package:flutter/material.dart';
import '../data/products.dart';   // the product list
import '../models/product.dart';  // the Product class
import 'cart_page.dart';          // page 3 (you'll make it later)
import 'shop_page.dart';          // page 1 (you'll make it later)

// StatefulWidget = a widget that can change while the app runs.
// We need it because the cart changes when the user adds items.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

// The State class holds the data that changes (the "state").
class _HomeShellState extends State<HomeShell> {
  int tab = 0; // which tab is open: 0 = Shop, 1 = Cart

  // The cart: productId -> quantity. Example: {1: 2, 4: 1}
  // means 2 backpacks and 1 bottle.
  final Map<int, int> cart = {};

  // Total number of items in the cart (shown in the badge).
  int get count => cart.values.fold(0, (a, b) => a + b);

  // Total price: add up price x quantity for every item in the cart.
  double get total => cart.entries.fold(
      0.0,
      (sum, e) =>
          sum + products.firstWhere((p) => p.id == e.key).price * e.value);

  // Add a product to the cart. setState() tells Flutter to redraw the screen.
  void add(Product p, int qty) {
    setState(() => cart[p.id] = (cart[p.id] ?? 0) + qty);
  }

  // Change a quantity by +1 or -1. If it reaches 0, remove the item.
  void change(int id, int delta) {
    setState(() {
      final n = (cart[id] ?? 0) + delta;
      if (n <= 0) {
        cart.remove(id);
      } else {
        cart[id] = n;
      }
    });
  }

  // Empty the cart and show a small message at the bottom.
  void checkout() {
    setState(() => cart.clear());
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Order placed!')));
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold = the basic screen layout (this is the "scaffolding").
    return Scaffold(
      // TOP BAR
      appBar: AppBar(
        title: Text(tab == 0 ? 'Nicanor_Bataluna' : 'My cart'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            // Badge puts the item count on top of the cart icon.
            child: Badge(
              label: Text('$count'),
              isLabelVisible: count > 0, // hidden when the cart is empty
              child: IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => setState(() => tab = 1), // go to cart tab
              ),
            ),
          ),
        ],
      ),

      // BODY: shows the Shop page or the Cart page depending on "tab".
      body: tab == 0
          ? ShopPage(onAdd: add)
          : CartPage(
              cart: cart,
              total: total,
              onChange: change,
              onCheckout: checkout,
            ),

      // BOTTOM NAVIGATION BAR
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.store), label: 'Shop'),
          NavigationDestination(icon: Icon(Icons.shopping_cart), label: 'Cart'),
        ],
      ),
    );
  }
}