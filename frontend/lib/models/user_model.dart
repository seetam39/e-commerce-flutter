class User {
  final String id;
  final String name;
  final String email;
  final String address;
  final List<String> wishlist;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.address = '',
    this.wishlist = const [],
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      address: json['address'] ?? '',
      wishlist: json['wishlist'] != null
          ? List<String>.from(json['wishlist'].map((e) => e is String ? e : e['_id']))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'address': address,
      'wishlist': wishlist,
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? address,
    List<String>? wishlist,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      address: address ?? this.address,
      wishlist: wishlist ?? this.wishlist,
    );
  }
}
