/// Wogzal API Configuration
///
/// Gemini API açar-sözini aşakda goýuň.
/// Environment variables:
/// - GEMINI_API_KEY: Gemini API açar-sözi
///
/// Eger production-da iş gutyrarysanyzsyzda:
/// 1. Google Cloud Console-da Generative AI API-ni açyň
/// 2. API key döredip alyň
/// 3. GEMINI_API_KEY environment variable-a goýuň
///
/// Development üzünde:
/// - Çeşit-çeşit: flutter build web --release --dart-define=GEMINI_API_KEY=your_key_here
///
abstract class AppConfig {
  static const String appName = 'Wogzal';
  static const String appVersion = '1.0.0';

  // Gemini API
  static const String geminiApiKey = 'AIzaSyCweS7qXvRad7-WGPNOXnfe3FL35R5bImU';

  // API endpoints
  static const String apiBaseUrl = 'https://api.wogzal.tm';
  static const String webSocketUrl = 'wss://ws.wogzal.tm';

  // Firebase
  static const String firebaseProjectId = 'wogzal-railway';

  // Feature flags
  static const bool enableAiTicketBooking = true;
  static const bool enablePdfDownload = true;
  static const bool enableRealTimeTracking = true;
}
