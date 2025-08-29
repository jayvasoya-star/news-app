import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvConfig {
  static String get newsApiKey => dotenv.env['NEWS_API_KEY'] ?? '';

  static bool get isApiKeyAvailable => newsApiKey.isNotEmpty;

  static void validateConfig() {
    if (!isApiKeyAvailable) {
      throw Exception(
        '❌ NEWS_API_KEY is not configured. Please check your .env file!',
      );
    } else {
      print('✅ API Key loaded: ${newsApiKey.substring(0, 8)}...');
    }
  }
}
