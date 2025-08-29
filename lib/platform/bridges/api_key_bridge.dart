import 'package:flutter/services.dart';

class ApiKeyProvider {
  static const MethodChannel _channel = MethodChannel('com.example.app/api_key');

  Future<String> getApiKey() async {
    try {
      final String apiKey = await _channel.invokeMethod('getApiKey');
      return apiKey;
    } on PlatformException catch (e) {
      throw Exception('Failed to get API key: ${e.message}');
    }
  }
}