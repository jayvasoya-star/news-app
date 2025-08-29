import 'package:news_app/core/error/failures.dart';
import 'package:news_app/core/utils/either.dart';
import 'package:news_app/features/data/models/article_dto.dart';

abstract class NewsRemoteDataSource {
  Future<Either<Failure, List<ArticleDto>>> getTopHeadlines({
    required String apiKey,
    required String country,
    required int page,
    required int pageSize,
  });

  Future<Either<Failure, List<ArticleDto>>> getEverything({
    required String apiKey,
    required String domains,
    required int page,
    required int pageSize,
  });
}
