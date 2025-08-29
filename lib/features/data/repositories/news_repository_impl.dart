import 'package:news_app/core/config/env_config.dart';
import 'package:news_app/core/constants/app_constants.dart';
import 'package:news_app/core/error/failures.dart';
import 'package:news_app/core/utils/either.dart';
import 'package:news_app/features/data/datasources/news_remote_data_source.dart';
import 'package:news_app/features/data/mappers/article_mapper.dart';
import 'package:news_app/features/domain/entities/news_article.dart';
import 'package:news_app/features/domain/entities/source.dart';
import 'package:news_app/features/domain/repositories/news_repository.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;

  NewsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<NewsArticle>>> getTopHeadlines({
    required int page,
    int pageSize = 10,
    List<String>? sourceIds,
  }) async {
    try {
      final apiKey = EnvConfig.newsApiKey;
      if (apiKey.isEmpty) {
        print('❌ API key is empty!');
        return const Left(
          PlatformFailure('API key not configured. Please check .env file'),
        );
      }

      print('📡 Fetching headlines with API key: ${apiKey.substring(0, 8)}...');
      print('📊 Page: $page, PageSize: $pageSize');

      final result = await remoteDataSource.getTopHeadlines(
        page: page,
        pageSize: pageSize,
        apiKey: apiKey,
        country: AppConstants.defaultCountry,
      );

      return result.fold(
        (failure) {
          print('❌ API Error: ${failure.message}');
          return Left(failure);
        },
        (articlesDto) {
          print('✅ Successfully fetched ${articlesDto.length} articles');
          if (articlesDto.isNotEmpty) {
            print('📰 First article: ${articlesDto.first.title}');
          }
          return Right(articlesDto.map((dto) => dto.toEntity()).toList());
        },
      );
    } catch (e) {
      print('❌ Repository error: $e');
      return Left(ParsingFailure('Repository error: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Source>>> getSources() async {
    return const Right([]); 
  }

  @override
  Future<Either<Failure, List<NewsArticle>>> getEverything({
    required String apiKey,
    required String domains,
    required int page,
    required int pageSize,
  }) async {
    final result = await remoteDataSource.getEverything(
      apiKey: apiKey,
      domains: domains,
      page: page,
      pageSize: pageSize,
    );

    return result.fold(
      (failure) => Left(failure),
      (dtoList) => Right(dtoList.map((dto) => dto.toEntity()).toList()),
    );
  }
}
