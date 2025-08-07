import 'package:flutter_dotenv/flutter_dotenv.dart';

enum EnvironmentType { development, production }

class Environment {
  static EnvironmentType _currentEnvironment = EnvironmentType.development;

  static EnvironmentType get currentEnvironment => _currentEnvironment;

  static void setEnvironment(EnvironmentType environment) {
    _currentEnvironment = environment;
  }

  static bool get isDevelopment =>
      _currentEnvironment == EnvironmentType.development;
  static bool get isProduction =>
      _currentEnvironment == EnvironmentType.production;

  // Initialize dotenv based on environment
  static Future<void> loadEnv() async {
    String envFile = isDevelopment ? '.env.development' : '.env.production';
    await dotenv.load(fileName: envFile);
  }

  // API Configuration
  static String get baseUrl {
    return dotenv.env['BASE_URL'] ?? _getFallbackBaseUrl();
  }

  static String _getFallbackBaseUrl() {
    switch (_currentEnvironment) {
      case EnvironmentType.development:
        return 'https://api-dev.yourapp.com';
      case EnvironmentType.production:
        return 'https://api.yourapp.com';
    }
  }

  // App Configuration
  static String get appName {
    return dotenv.env['APP_NAME'] ?? _getFallbackAppName();
  }

  static String _getFallbackAppName() {
    switch (_currentEnvironment) {
      case EnvironmentType.development:
        return 'Study Flow Dev';
      case EnvironmentType.production:
        return 'Study Flow';
    }
  }

  // API Keys
  static String get geminiApiKey {
    return dotenv.env['GEMINI_API_KEY'] ?? _getFallbackGeminiKey();
  }

  static String _getFallbackGeminiKey() {
    switch (_currentEnvironment) {
      case EnvironmentType.development:
        return "AIzaSyDzGlP7Z3QaieecbHkNGhL0KqifFzuNZ2E"; // Dev key
      case EnvironmentType.production:
        return "YOUR_PRODUCTION_GEMINI_API_KEY"; // Production key
    }
  }

  static String get stripePublishableKey {
    return dotenv.env['STRIPE_PUBLISHABLE_KEY'] ??
        _getFallbackStripePublishableKey();
  }

  static String _getFallbackStripePublishableKey() {
    switch (_currentEnvironment) {
      case EnvironmentType.development:
        return "pk_test_51R3IJBFtxQnZvWla1vcqzKO8NyUiQWwt2PAqjrUWObCfOeDVCJajuz1TP1NaBxQekqcF79sJxjIZjEKJmzsDCRrx00fuOf05bj";
      case EnvironmentType.production:
        return "YOUR_PRODUCTION_STRIPE_PUBLISHABLE_KEY";
    }
  }

  static String get stripeSecretKey {
    return dotenv.env['STRIPE_SECRET_KEY'] ?? _getFallbackStripeSecretKey();
  }

  static String _getFallbackStripeSecretKey() {
    switch (_currentEnvironment) {
      case EnvironmentType.development:
        return "sk_test_51R3IJBFtxQnZvWlaRgpxuFnEgx7RRemdYPVhduH2OKgBbMpoaFZUaCB0Dp9kKgpwLKPgV5lZVYeAKxQ9JDKPHhEw00qQPPscvO";
      case EnvironmentType.production:
        return "YOUR_PRODUCTION_STRIPE_SECRET_KEY";
    }
  }

  // LiveStream Configuration
  static String get liveStreamAppId {
    return dotenv.env['LIVESTREAM_APP_ID'] ?? _getFallbackLiveStreamAppId();
  }

  static String _getFallbackLiveStreamAppId() {
    switch (_currentEnvironment) {
      case EnvironmentType.development:
        return "5b8f3dd4b62e47e593ee25e2562b3357"; // Dev app ID
      case EnvironmentType.production:
        return "YOUR_PRODUCTION_LIVESTREAM_APP_ID"; // Production app ID
    }
  }

  static String get liveStreamChannelName {
    return dotenv.env['LIVESTREAM_CHANNEL_NAME'] ??
        _getFallbackLiveStreamChannelName();
  }

  static String _getFallbackLiveStreamChannelName() {
    switch (_currentEnvironment) {
      case EnvironmentType.development:
        return "developmentChannel";
      case EnvironmentType.production:
        return "productionChannel";
    }
  }

  static String get liveStreamToken {
    return dotenv.env['LIVESTREAM_TOKEN'] ?? _getFallbackLiveStreamToken();
  }

  static String _getFallbackLiveStreamToken() {
    switch (_currentEnvironment) {
      case EnvironmentType.development:
        return "007eJxTYOj+H/yxo1Yn8fqmlX8WN9ROnXKqNkLiYXWYPdONVxw8S0sVGEyTLNKMU1JMksyMUk3MU00tjVNTjUyByMwoydjY1Dz424X0hkBGBiM/WWZGBggE8XkZSlKLSzwqC1KLQlKTMxgYAAxaI/A=";
      case EnvironmentType.production:
        return "YOUR_PRODUCTION_LIVESTREAM_TOKEN";
    }
  }

  // Debug Configuration
  static bool get enableLogging {
    String? envValue = dotenv.env['ENABLE_LOGGING'];
    if (envValue != null) {
      return envValue.toLowerCase() == 'true';
    }
    return isDevelopment;
  }

  static bool get enableDebugMode {
    String? envValue = dotenv.env['ENABLE_DEBUG_MODE'];
    if (envValue != null) {
      return envValue.toLowerCase() == 'true';
    }
    return isDevelopment;
  }
}
