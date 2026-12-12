// A Product is a simple data class: it just holds information.
class Product {
  final int id;        // unique number, used as the key in the cart
  final String name;   // shown on cards and the detail page
  final double price;  // price in dollars
  final String emoji;  // stands in for a product image
  final String desc;   // description shown on the detail page

  // "const" lets us create fixed products that never change.
  // The order here matters: Product(1, 'Name', 59, '🎒', 'Description')
  const Product(this.id, this.name, this.price, this.emoji, this.desc);
}
