import 'package:flutter/foundation.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

class WishlistProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Product> _wishlist = [];
  bool _isLoading = false;
  String? _error;

  List<Product> get wishlist => _wishlist;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchWishlist() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.getWishlist();
      _wishlist = (response['wishlist'] as List)
          .map((e) => Product.fromJson(e))
          .toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addToWishlist(String productId) async {
    _error = null;

    try {
      final response = await _apiService.addToWishlist(productId);
      _wishlist = (response['wishlist'] as List)
          .map((e) => Product.fromJson(e))
          .toList();
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> removeFromWishlist(String productId) async {
    _error = null;

    try {
      final response = await _apiService.removeFromWishlist(productId);
      _wishlist = (response['wishlist'] as List)
          .map((e) => Product.fromJson(e))
          .toList();
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  bool isInWishlist(String productId) {
    return _wishlist.any((p) => p.id == productId);
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
