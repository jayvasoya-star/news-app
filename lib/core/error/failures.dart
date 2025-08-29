import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

class ServerFailure extends Failure {
  final int? statusCode;

  const ServerFailure(super.message, {this.statusCode});

  @override
  List<Object> get props => [message, statusCode ?? 0];
}

class ParsingFailure extends Failure {
  const ParsingFailure(super.message);
}

class PlatformFailure extends Failure {
  const PlatformFailure(super.message);
}

class CacheFailure extends Failure {
  const CacheFailure(super.message);
}