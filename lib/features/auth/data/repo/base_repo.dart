import 'package:dartz/dartz.dart';
import 'package:maher_test/core/configs/network.dart';
import 'package:maher_test/core/errors/exceptions.dart';
import 'package:maher_test/core/errors/failures.dart';

import '../../../../core/errors/error_mapper.dart';

abstract class BaseRepository {
  final NetworkInfo _networkInfo;

  BaseRepository(
    this._networkInfo,
  );

  Future<Either<Failure, T>> handleNetworkCall<T>({
    required Future<T> Function() remoteCall,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        final result = await remoteCall();
        return Right(result);
      } on UnauthorizedException catch (e) {
        return Left(mapExceptionToFailure(e));
      } on Exception catch (e) {
        return Left(mapExceptionToFailure(e));
      }
    } else {
      return const Left(NetworkFailure());
    }
  }
}
