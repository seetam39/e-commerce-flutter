import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../config/app_config.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  User? _user;
  bool _isLoading = false;
  String? _error;
  bool _isInitialized = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;
  bool get isInitialized => _isInitialized;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(AppConfig.tokenKey);
    final userData = prefs.getString(AppConfig.userKey);

    if (token != null && userData != null) {
      _apiService.setToken(token);
      // Validate token by fetching current user
      try {
        final response = await _apiService.getCurrentUser();
        _user = User.fromJson(response['user']);
        // Update user data in case it changed
        await prefs.setString(AppConfig.userKey, jsonEncode(response['user']));
      } catch (e) {
        // Token is invalid, clear everything
        await prefs.remove(AppConfig.tokenKey);
        await prefs.remove(AppConfig.userKey);
        _apiService.setToken(null);
        _user = null;
      }
    }
    _isInitialized = true;
    notifyListeners();
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    String address = '',
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.register(
        name: name,
        email: email,
        password: password,
        address: address,
      );

      _user = User.fromJson(response['user']);
      _apiService.setToken(response['token']);

      // Save to local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConfig.tokenKey, response['token']);
      await prefs.setString(AppConfig.userKey, jsonEncode(response['user']));

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.login(
        email: email,
        password: password,
      );

      _user = User.fromJson(response['user']);
      _apiService.setToken(response['token']);

      // Save to local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConfig.tokenKey, response['token']);
      await prefs.setString(AppConfig.userKey, jsonEncode(response['user']));

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConfig.tokenKey);
    await prefs.remove(AppConfig.userKey);
    _apiService.setToken(null);
    _user = null;
    notifyListeners();
  }

  Future<bool> updateProfile({
    String? name,
    String? email,
    String? address,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.updateProfile(
        name: name,
        email: email,
        address: address,
      );

      _user = User.fromJson(response['user']);

      // Update local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConfig.userKey, jsonEncode(response['user']));

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
