// This imports the Product class from the file you just made.
// ".." means "go up one folder", from data/ to lib/.
import '../models/product.dart';

// The shop's product list. Each line is one product:
// Product(id, name, price, emoji, description)
const products = [
  Product(1, 'Trail Backpack', 59, '🎒', 'Water-resistant 24 L pack with a laptop sleeve.'),
  Product(2, 'Canvas Sneakers', 45, '👟', 'Lightweight everyday sneakers.'),
  Product(3, 'Wool Beanie', 18, '🧢', 'Soft knit cap for cold mornings.'),
  Product(4, 'Steel Bottle', 22, '🧴', 'Insulated bottle, cold for 24 hours.'),
  Product(5, 'Sunglasses', 32, '🕶️', 'Polarized lenses, lightweight frame.'),
  Product(6, 'Desk Lamp', 39, '💡', 'Dimmable LED lamp with flexible neck.'),
];