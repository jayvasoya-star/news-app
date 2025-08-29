import 'package:news_app/core/error/failures.dart';
import 'package:news_app/core/utils/either.dart';
import 'package:news_app/features/domain/entities/source.dart';
import 'package:news_app/features/domain/repositories/news_repository.dart';

class GetSources {
  final NewsRepository repository;

  GetSources(this.repository);

  Future<Either<Failure, List<Source>>> call() async {
    return repository.getSources();
  }
}
