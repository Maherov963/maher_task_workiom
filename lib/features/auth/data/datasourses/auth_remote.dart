import 'package:dartz/dartz.dart';
import 'package:maher_test/core/utils/api_client.dart';
import 'package:maher_test/features/auth/domain/models/edition.dart';
import 'package:maher_test/features/auth/domain/models/password_policy.dart';
import 'package:maher_test/features/auth/domain/models/tenant_regestrition.dart';

import '../../domain/models/login_model.dart';
import 'links.dart';

abstract class AuthRemoteDataSource {
  Future<Unit> getCurrentLoginInformations({String? token});
  Future<List<EditionModel>> getEditionsForSelect();
  Future<PasswordPolicy> getPasswordComplexitySetting();
  Future<int?> isTenantAvailable(String tenant);
  Future<Unit> registerTenant(
    String timezone,
    TenantRegestrition tenantRegestrition,
  );
  Future<String?> authenticate(LoginModel loginmodel);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSourceImpl(this._apiClient);

  @override
  Future<Unit> getCurrentLoginInformations({String? token}) async {
    return await _apiClient.get<Unit>(
      headers: token == null ? null : {"token": token},
      url: getCurrentLoginInformationsLink,
      parseResponse: (_) => unit,
    );
  }

  @override
  Future<List<EditionModel>> getEditionsForSelect() async {
    return await _apiClient.get<List<EditionModel>>(
      url: getEditionsForSelectLink,
      parseResponse: (data) => (data['result']['editionsWithFeatures'] as List)
          .map((e) => EditionModel.fromJson(e))
          .toList(),
    );
  }

  @override
  Future<PasswordPolicy> getPasswordComplexitySetting() async {
    return await _apiClient.get<PasswordPolicy>(
      url: getPasswordComplexitySettingLink,
      parseResponse: (data) =>
          PasswordPolicy.fromJson(data['result']['setting']),
    );
  }

  @override
  Future<int?> isTenantAvailable(String tenant) async {
    return await _apiClient.post<int?>(
      url: isTenantAvailableLink,
      body: {"tenancyName": tenant},
      parseResponse: (data) => data["result"]["tenantId"],
    );
  }

  @override
  Future<Unit> registerTenant(
    String timezone,
    TenantRegestrition tenantRegestrition,
  ) async {
    return await _apiClient.post<Unit>(
      url: registerTenantLink(timezone: timezone),
      body: tenantRegestrition.toJson(),
      parseResponse: (data) => unit,
    );
  }

  @override
  Future<String?> authenticate(LoginModel loginmodel) async {
    return await _apiClient.post<String?>(
      url: authenticateLink,
      body: loginmodel.toJson(),
      parseResponse: (data) => data,
    );
  }
}
