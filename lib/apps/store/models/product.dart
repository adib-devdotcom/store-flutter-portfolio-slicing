class Product {
  final int id;
  final String name;
  final String description;
  final String price;
  final double rating;
  final int reviews;
  final String image;
  final List<String> colors;
  final String? label;
  final String? discount;
  final String? bg;

  final String category;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.image,
    required this.colors,
    required this.category,
    this.label,
    this.discount,
    this.bg,
  });
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, required this.quantity});
}
