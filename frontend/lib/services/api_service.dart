import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  String? _token;

  void setToken(String? token) {
    _token = token;
  }

  Map<String, String> get _headers {
    final headers = {
      'Content-Type': 'application/json',
    };
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  // ==================== AUTH API ====================

  // POST /api/auth/register
  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    String address = '',
  }) async {
    final response = await http.post(
      Uri.parse('${AppConfig.apiBaseUrl}/auth/register'),
      headers: _headers,
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
        'address': address,
      }),
    );
    return _handleResponse(response);
  }

  // POST /api/auth/login
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('${AppConfig.apiBaseUrl}/auth/login'),
      headers: _headers,
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );
    return _handleResponse(response);
  }

  // GET /api/auth/me
  Future<Map<String, dynamic>> getCurrentUser() async {
    final response = await http.get(
      Uri.parse('${AppConfig.apiBaseUrl}/auth/me'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // PUT /api/auth/profile
  Future<Map<String, dynamic>> updateProfile({
    String? name,
    String? email,
    String? address,
  }) async {
    final response = await http.put(
      Uri.parse('${AppConfig.apiBaseUrl}/auth/profile'),
      headers: _headers,
      body: jsonEncode({
        if (name != null) 'name': name,
        if (email != null) 'email': email,
        if (address != null) 'address': address,
      }),
    );
    return _handleResponse(response);
  }

  // ==================== PRODUCTS API ====================

  // GET /api/products
  Future<Map<String, dynamic>> getProducts({
    String? search,
    String? category,
    int page = 1,
    int limit = 10,
  }) async {
    final queryParams = {
      'page': page.toString(),
      'limit': limit.toString(),
    };
    if (search != null && search.isNotEmpty) queryParams['search'] = search;
    if (category != null && category != 'all') queryParams['category'] = category;

    final uri = Uri.parse('${AppConfig.apiBaseUrl}/products').replace(
      queryParameters: queryParams,
    );
    final response = await http.get(uri, headers: _headers);
    return _handleResponse(response);
  }

  // GET /api/products/:id
  Future<Map<String, dynamic>> getProductById(String id) async {
    final response = await http.get(
      Uri.parse('${AppConfig.apiBaseUrl}/products/$id'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // GET /api/products/categories
  Future<Map<String, dynamic>> getCategories() async {
    final response = await http.get(
      Uri.parse('${AppConfig.apiBaseUrl}/products/categories'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // ==================== CART API ====================

  // GET /api/cart
  Future<Map<String, dynamic>> getCart() async {
    final response = await http.get(
      Uri.parse('${AppConfig.apiBaseUrl}/cart'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // POST /api/cart
  Future<Map<String, dynamic>> addToCart({
    required String productId,
    int quantity = 1,
  }) async {
    final response = await http.post(
      Uri.parse('${AppConfig.apiBaseUrl}/cart'),
      headers: _headers,
      body: jsonEncode({
        'productId': productId,
        'quantity': quantity,
      }),
    );
    return _handleResponse(response);
  }

  // PUT /api/cart/:productId
  Future<Map<String, dynamic>> updateCartItem({
    required String productId,
    required int quantity,
  }) async {
    final response = await http.put(
      Uri.parse('${AppConfig.apiBaseUrl}/cart/$productId'),
      headers: _headers,
      body: jsonEncode({
        'quantity': quantity,
      }),
    );
    return _handleResponse(response);
  }

  // DELETE /api/cart/:productId
  Future<Map<String, dynamic>> removeFromCart(String productId) async {
    final response = await http.delete(
      Uri.parse('${AppConfig.apiBaseUrl}/cart/$productId'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // DELETE /api/cart
  Future<Map<String, dynamic>> clearCart() async {
    final response = await http.delete(
      Uri.parse('${AppConfig.apiBaseUrl}/cart'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // ==================== ORDERS API ====================

  // POST /api/orders
  Future<Map<String, dynamic>> createOrder({
    required String shippingAddress,
  }) async {
    final response = await http.post(
      Uri.parse('${AppConfig.apiBaseUrl}/orders'),
      headers: _headers,
      body: jsonEncode({
        'shippingAddress': shippingAddress,
      }),
    );
    return _handleResponse(response);
  }

  // GET /api/orders
  Future<Map<String, dynamic>> getOrders() async {
    final response = await http.get(
      Uri.parse('${AppConfig.apiBaseUrl}/orders'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // GET /api/orders/:id
  Future<Map<String, dynamic>> getOrderById(String id) async {
    final response = await http.get(
      Uri.parse('${AppConfig.apiBaseUrl}/orders/$id'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // PUT /api/orders/:id/cancel
  Future<Map<String, dynamic>> cancelOrder(String id) async {
    final response = await http.put(
      Uri.parse('${AppConfig.apiBaseUrl}/orders/$id/cancel'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // ==================== WISHLIST API ====================

  // GET /api/wishlist
  Future<Map<String, dynamic>> getWishlist() async {
    final response = await http.get(
      Uri.parse('${AppConfig.apiBaseUrl}/wishlist'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // POST /api/wishlist
  Future<Map<String, dynamic>> addToWishlist(String productId) async {
    final response = await http.post(
      Uri.parse('${AppConfig.apiBaseUrl}/wishlist'),
      headers: _headers,
      body: jsonEncode({
        'productId': productId,
      }),
    );
    return _handleResponse(response);
  }

  // DELETE /api/wishlist/:productId
  Future<Map<String, dynamic>> removeFromWishlist(String productId) async {
    final response = await http.delete(
      Uri.parse('${AppConfig.apiBaseUrl}/wishlist/$productId'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // ==================== HELPER ====================

  Map<String, dynamic> _handleResponse(http.Response response) {
    final data = jsonDecode(response.body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return data;
    } else {
      throw ApiException(
        message: data['message'] ?? 'Something went wrong',
        statusCode: response.statusCode,
      );
    }
  }
}

class ApiException implements Exception {
  final String message;
  final int statusCode;

  ApiException({required this.message, required this.statusCode});

  @override
  String toString() => message;
}
