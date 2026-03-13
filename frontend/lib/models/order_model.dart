import 'product_model.dart';

class OrderItem {
  final String id;
  final Product? product;
  final int quantity;
  final double price;
  final String name;
  final String image;

  OrderItem({
    required this.id,
    this.product,
    required this.quantity,
    required this.price,
    required this.name,
    this.image = '',
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['_id'] ?? '',
      product: json['product'] != null ? Product.fromJson(json['product']) : null,
      quantity: json['quantity'] ?? 1,
      price: (json['price'] ?? 0).toDouble(),
      name: json['name'] ?? '',
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'product': product?.toJson(),
      'quantity': quantity,
      'price': price,
      'name': name,
      'image': image,
    };
  }

  double get totalPrice => price * quantity;
}

class Order {
  final String id;
  final String userId;
  final List<OrderItem> products;
  final String shippingAddress;
  final double totalPrice;
  final String orderStatus;
  final String paymentMethod;
  final bool isPaid;
  final DateTime? paidAt;
  final DateTime createdAt;

  Order({
    required this.id,
    required this.userId,
    required this.products,
    required this.shippingAddress,
    required this.totalPrice,
    required this.orderStatus,
    this.paymentMethod = 'cash on delivery',
    this.isPaid = false,
    this.paidAt,
    required this.createdAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['_id'] ?? '',
      userId: json['user'] ?? '',
      products: json['products'] != null
          ? List<OrderItem>.from(
              json['products'].map((e) => OrderItem.fromJson(e)),
            )
          : [],
      shippingAddress: json['shippingAddress']?['address'] ?? '',
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
      orderStatus: json['orderStatus'] ?? 'pending',
      paymentMethod: json['paymentMethod'] ?? 'cash on delivery',
      isPaid: json['isPaid'] ?? false,
      paidAt: json['paidAt'] != null ? DateTime.parse(json['paidAt']) : null,
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': userId,
      'products': products.map((e) => e.toJson()).toList(),
      'shippingAddress': {'address': shippingAddress},
      'totalPrice': totalPrice,
      'orderStatus': orderStatus,
      'paymentMethod': paymentMethod,
      'isPaid': isPaid,
      'paidAt': paidAt?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  int get totalItems => products.fold(0, (sum, item) => sum + item.quantity);

  String get statusDisplay {
    switch (orderStatus) {
      case 'pending':
        return 'Pending';
      case 'processing':
        return 'Processing';
      case 'shipped':
        return 'Shipped';
      case 'delivered':
        return 'Delivered';
      case 'cancelled':
        return 'Cancelled';
      default:
        return orderStatus;
    }
  }
}
