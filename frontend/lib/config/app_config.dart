import 'package:flutter/foundation.dart';

class AppConfig {
  // API Base URL - Change this to your server URL
  // For Android Emulator: Use http://10.0.2.2:3000/api
  // For iOS Simulator: Use http://localhost:3000/api
  // For Physical Device: Use http://<your-computer-ip>:3000/api
  // For Web: Use http://localhost:3000/api (or your computer's IP)
  
  // Get the appropriate API URL based on the platform
  static String get apiBaseUrl {
    if (kIsWeb) {
      // For web, use localhost (browser cannot access 10.0.2.2)
      return 'http://localhost:3000/api';
    }
    // For mobile apps (Android/iOS), use 10.0.2.2 for emulator
    return 'http://10.0.2.2:3000/api';
  }
  
  // App Constants
  static const String appName = 'E-Commerce';
  static const int splashDuration = 2; // seconds
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  
  // Categories
  static const List<String> categories = [
    'all',
    'electronics',
    'clothing',
    'books',
    'home',
    'sports',
    'toys',
    'other',
  ];
}
