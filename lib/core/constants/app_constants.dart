// App-wide constants
const String appName = 'Mobikio';
const String appVersion = '1.0.0';

// API Endpoints (prepare for future use)
const String baseUrl = 'https://api.mobikio.com';
const String apiVersion = '/v1';

// Timeouts
const Duration apiTimeout = Duration(seconds: 30);
const Duration mockDelay = Duration(milliseconds: 800); // Simulates network latency

// Currencies
class AppConstants {
  static const String defaultCurrency = 'GBP';
  static const String currencySymbol = '£';
}
