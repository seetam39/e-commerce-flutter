import 'product_model.dart';

class CartItem {
  final String id;
  final Product product;
  final int quantity;
  final double price;

  CartItem({
    required this.id,
    required this.product,
    required this.quantity,
    required this.price,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['_id'] ?? '',
      product: Product.fromJson(json['product'] ?? {}),
      quantity: json['quantity'] ?? 1,
      price: (json['price'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'product': product.toJson(),
      'quantity': quantity,
      'price': price,
    };
  }

  double get totalPrice => price * quantity;
}

class Cart {
  final String id;
  final String userId;
  final List<CartItem> products;
  final double totalPrice;

  Cart({
    required this.id,
    required this.userId,
    required this.products,
    required this.totalPrice,
  });

  factory Cart.fromJson(Map<String, dynamic> json) {
    return Cart(
      id: json['_id'] ?? '',
      userId: json['user'] ?? '',
      products: json['products'] != null
          ? List<CartItem>.from(
              json['products'].map((e) => CartItem.fromJson(e)),
            )
          : [],
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': userId,
      'products': products.map((e) => e.toJson()).toList(),
      'totalPrice': totalPrice,
    };
  }

  int get totalItems => products.fold(0, (sum, item) => sum + item.quantity);
}
