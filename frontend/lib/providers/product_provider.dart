import 'package:flutter/foundation.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Product> _products = [];
  Product? _selectedProduct;
  List<String> _categories = [];
  String _selectedCategory = 'all';
  String _searchQuery = '';
  bool _isLoading = false;
  String? _error;
  int _currentPage = 1;
  int _totalPages = 1;

  List<Product> get products => _products;
  Product? get selectedProduct => _selectedProduct;
  List<String> get categories => _categories;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get currentPage => _currentPage;
  int get totalPages => _totalPages;
  bool get hasMore => _currentPage < _totalPages;

  Future<void> fetchProducts({
    bool refresh = false,
    String? category,
    String? search,
  }) async {
    if (_isLoading) return;

    if (refresh) {
      _currentPage = 1;
      _products = [];
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.getProducts(
        search: search ?? _searchQuery,
        category: category ?? _selectedCategory,
        page: _currentPage,
      );

      final newProducts = (response['products'] as List)
          .map((e) => Product.fromJson(e))
          .toList();

      if (refresh) {
        _products = newProducts;
      } else {
        _products.addAll(newProducts);
      }

      _totalPages = response['totalPages'] ?? 1;
      _currentPage = response['currentPage'] ?? 1;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchProductById(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.getProductById(id);
      _selectedProduct = Product.fromJson(response['product']);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchCategories() async {
    try {
      final response = await _apiService.getCategories();
      _categories = ['all', ...List<String>.from(response['categories'])];
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  void setCategory(String category) {
    _selectedCategory = category;
    fetchProducts(refresh: true);
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
  }

  void search(String query) {
    _searchQuery = query;
    fetchProducts(refresh: true);
  }

  void clearSearch() {
    _searchQuery = '';
    fetchProducts(refresh: true);
  }

  void loadMore() {
    if (hasMore && !_isLoading) {
      _currentPage++;
      fetchProducts();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clearSelectedProduct() {
    _selectedProduct = null;
    notifyListeners();
  }
}
