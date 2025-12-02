import 'package:dartz/dartz.dart';
import 'package:maher_test/core/errors/failures.dart';
import 'handle_failures.dart';

mixin StatesHandler {
  ProviderStates failureOrDataToState<T>(Either<Failure, T> either) {
    return either.fold(
      (failure) {
        handleFailure(failure);
        return ErrorState(failure: failure);
      },
      (data) {
        return DataState<T>(
          data: data,
        );
      },
    );
  }
}

abstract class ProviderStates {
  const ProviderStates();
}

class ErrorState extends ProviderStates {
  final Failure failure;

  const ErrorState({required this.failure});
}

class DataState<T> extends ProviderStates {
  final T data;

  DataState({required this.data});
}
