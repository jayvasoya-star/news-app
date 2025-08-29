import 'package:dio/dio.dart';
import 'package:news_app/core/constants/app_constants.dart';
import 'package:news_app/core/error/failures.dart';
import 'package:news_app/core/utils/either.dart';
import 'package:news_app/features/data/datasources/news_remote_data_source.dart';
import 'package:news_app/features/data/models/article_dto.dart';

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final Dio dio;

  NewsRemoteDataSourceImpl(this.dio);

  @override
  Future<Either<Failure, List<ArticleDto>>> getTopHeadlines({
    required String apiKey,
    required String country,
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await dio.get(
        '${AppConstants.newsApiBaseUrl}/top-headlines',
        queryParameters: {
          'country': country,
          'page': page,
          'pageSize': pageSize,
          'apiKey': apiKey,
        },
      );

      final articles = (response.data['articles'] as List)
          .map((json) => ArticleDto.fromJson(json))
          .toList();

      return Right(articles);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ArticleDto>>> getEverything({
    required String apiKey,
    required String domains,
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await dio.get(
        '${AppConstants.newsApiBaseUrl}/everything',
        queryParameters: {
          'domains': domains,
          'page': page,
          'pageSize': pageSize,
          'apiKey': apiKey,
        },
      );

      final articles = (response.data['articles'] as List)
          .map((json) => ArticleDto.fromJson(json))
          .toList();

      return Right(articles);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
