import 'package:news_app/core/constants/app_constants.dart';
import 'package:news_app/core/error/failures.dart';
import 'package:news_app/core/utils/either.dart';
import 'package:news_app/features/domain/entities/news_article.dart';
import 'package:news_app/features/domain/repositories/news_repository.dart';

class GetTopHeadlines {
  final NewsRepository repository;

  GetTopHeadlines(this.repository);

  Future<Either<Failure, List<NewsArticle>>> call({
    required int page,
    int pageSize = 10,
    List<String>? sourceIds,
  }) async {
    return repository.getEverything(
      page: page,
      pageSize: pageSize,
      apiKey: AppConstants.newsApiBaseUrl,
      domains: "wsj.com",
    );
  }
}
