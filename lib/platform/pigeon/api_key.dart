import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/platform/api_key.g.dart',
    kotlinOut: 'android/app/src/main/kotlin/com/example/news_app/ApiKey.g.kt',
    kotlinOptions: KotlinOptions(package: "com.example.news_app"),
  ),
)
@HostApi()
abstract class ApiKeyApi {
  String getApiKey();
}
