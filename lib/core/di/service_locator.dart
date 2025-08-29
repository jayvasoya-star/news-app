import 'package:get_it/get_it.dart';
import 'package:news_app/features/data/datasources/news_remote_data_source.dart';
import 'package:news_app/features/data/datasources/news_remote_data_source_impl.dart';
import 'package:news_app/features/data/repositories/news_repository_impl.dart';
import 'package:news_app/features/domain/repositories/apis.dart';
import 'package:news_app/features/domain/repositories/news_repository.dart';
import 'package:news_app/features/domain/usecases/get_sources.dart';
import 'package:news_app/features/domain/usecases/get_top_headlines.dart';
import 'package:news_app/features/presentation/cubit/news_list/news_list_cubit.dart';

final GetIt sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(Apis.createApis);

  sl.registerLazySingleton<NewsRemoteDataSource>(
    () => NewsRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<NewsRepository>(
    () => NewsRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton(() => GetTopHeadlines(sl()));
  sl.registerLazySingleton(() => GetSources(sl()));

  sl.registerFactory(() => NewsListCubit(sl()));
}
