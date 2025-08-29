import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:news_app/core/constants/app_constants.dart';

class Apis {
  static Dio createApis() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.newsApiBaseUrl,
        connectTimeout: const Duration(
          milliseconds: AppConstants.connectTimeout,
        ),
        receiveTimeout: const Duration(
          milliseconds: AppConstants.receiveTimeout,
        ),
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final apiKey = dotenv.env['NEWS_API_KEY'];
          if (apiKey == null || apiKey.isEmpty) {
            throw Exception("NEWS_API_KEY is missing in .env file");
          }

          options.queryParameters["apiKey"] = apiKey;

          assert(() {
            print("➡️ ${options.method} ${options.uri}");
            return true;
          }());
          return handler.next(options);
        },
        onError: (error, handler) async {
          if (error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.receiveTimeout ||
              error.type == DioExceptionType.sendTimeout) {
            final options = error.requestOptions;
            await Future.delayed(const Duration(seconds: 1));
            return handler.resolve(await dio.fetch(options));
          }
          return handler.next(error);
        },
      ),
    );

    return dio;
  }
}
