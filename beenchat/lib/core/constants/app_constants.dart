class AppConstants {
  // API Constants
  static const String baseUrl = 'https://api.beenchat.com';
  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;
  
  // App Constants
  static const String appName = 'BeenChat';
  static const String appVersion = '1.0.0';
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String themeKey = 'app_theme';
  
  // Error Messages
  static const String networkError = 'Erreur de connexion réseau';
  static const String serverError = 'Erreur du serveur';
  static const String unknownError = 'Une erreur inconnue s\'est produite';
} 