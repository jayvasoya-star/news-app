import 'package:news_app/core/error/failures.dart';
import 'package:news_app/core/utils/either.dart';
import 'package:news_app/features/domain/entities/news_article.dart';
import 'package:news_app/features/domain/entities/source.dart';

abstract class NewsRepository {
  Future<Either<Failure, List<NewsArticle>>> getTopHeadlines({
    required int page,
    int pageSize = 10,
    List<String>? sourceIds,
  });

  Future<Either<Failure, List<Source>>> getSources();
  Future<Either<Failure, List<NewsArticle>>> getEverything({
    required String apiKey,
    required String domains,
    required int page,
    required int pageSize,
  });
}
