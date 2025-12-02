import 'package:dartz/dartz.dart';
import 'package:maher_test/core/errors/failures.dart';
import 'package:maher_test/features/auth/domain/models/edition.dart';
import 'package:maher_test/features/auth/domain/models/login_model.dart';
import 'package:maher_test/features/auth/domain/models/password_policy.dart';
import 'package:maher_test/features/auth/domain/models/tenant_regestrition.dart';

import '../datasourses/auth_remote.dart';
import 'base_repo.dart';

abstract class AuthRepository {
  Future<Either<Failure, Unit>> getCurrentLoginInformations({String? token});
  Future<Either<Failure, List<EditionModel>>> getEditionsForSelect();
  Future<Either<Failure, PasswordPolicy>> getPasswordComplexitySetting();
  Future<Either<Failure, int?>> isTenantAvailable(String tenant);
  Future<Either<Failure, Unit>> registerTenant(
    String timezone,
    TenantRegestrition tenantRegestrition,
  );
  Future<Either<Failure, String?>> authenticate(LoginModel loginModel);
}

class AuthRepositoryImpl extends BaseRepository implements AuthRepository {
  final AuthRemoteDataSource _authRemoteDataSource;
  AuthRepositoryImpl(
    super.networkInfo,
    this._authRemoteDataSource,
  );
  @override
  Future<Either<Failure, Unit>> getCurrentLoginInformations(
      {String? token}) async {
    return await handleNetworkCall<Unit>(
      remoteCall: () =>
          _authRemoteDataSource.getCurrentLoginInformations(token: token),
    );
  }

  @override
  Future<Either<Failure, List<EditionModel>>> getEditionsForSelect() async {
    return await handleNetworkCall<List<EditionModel>>(
      remoteCall: () => _authRemoteDataSource.getEditionsForSelect(),
    );
  }

  @override
  Future<Either<Failure, PasswordPolicy>> getPasswordComplexitySetting() async {
    return await handleNetworkCall<PasswordPolicy>(
      remoteCall: () => _authRemoteDataSource.getPasswordComplexitySetting(),
    );
  }

  @override
  Future<Either<Failure, int?>> isTenantAvailable(String tenant) async {
    return await handleNetworkCall<int?>(
      remoteCall: () => _authRemoteDataSource.isTenantAvailable(tenant),
    );
  }

  @override
  Future<Either<Failure, Unit>> registerTenant(
      String timezone, TenantRegestrition tenantRegestrition) async {
    return await handleNetworkCall<Unit>(
      remoteCall: () =>
          _authRemoteDataSource.registerTenant(timezone, tenantRegestrition),
    );
  }

  @override
  Future<Either<Failure, String?>> authenticate(LoginModel loginModel) async {
    return await handleNetworkCall<String?>(
      remoteCall: () => _authRemoteDataSource.authenticate(loginModel),
    );
  }
}
