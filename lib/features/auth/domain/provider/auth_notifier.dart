import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:maher_test/core/errors/failures.dart';
import 'package:maher_test/core/utils/states_handler.dart';
import 'package:maher_test/features/auth/data/repo/auth_repo.dart';
import 'package:maher_test/features/auth/domain/models/login_model.dart';
import 'package:maher_test/features/auth/domain/models/password_policy.dart';
import 'package:maher_test/features/auth/domain/models/tenant_regestrition.dart';

import '../models/edition.dart';

class AuthNotifier extends ChangeNotifier with StatesHandler {
  final AuthRepository _repository;
  AuthNotifier(this._repository);
  PasswordPolicy? passwordPolicy;
  List<EditionModel>? editions;
  bool isLoadingPasswordPolicy = false;
  bool isLoadinggetEditions = false;
  bool isLoadingCheckTenant = false;
  bool isLoadingregisterTenant = false;
  bool isLoadingauthenticate = false;

  Future<ProviderStates> _wrapLoading<T>(
    Future<Either<Failure, T>> Function() fn, {
    Function(bool)? loadingSetter,
  }) async {
    loadingSetter?.call(true);
    notifyListeners();

    final result = await fn();

    loadingSetter?.call(false);
    notifyListeners();

    return failureOrDataToState<T>(result);
  }

  Future<ProviderStates> getCurrentLoginInformations({String? token}) =>
      _wrapLoading<Unit>(
              () => _repository.getCurrentLoginInformations(token: token))
          .then((state) {
        if (state is DataState<Unit>) {}
        return state;
      });

  Future<ProviderStates> getEditionsForSelect() =>
      _wrapLoading<List<EditionModel>>(
        () => _repository.getEditionsForSelect(),
        loadingSetter: (p0) => isLoadinggetEditions = p0,
      ).then((state) {
        if (state is DataState<List<EditionModel>>) {
          editions = state.data;
        }
        return state;
      });

  Future<ProviderStates> getPasswordComplexitySetting() =>
      _wrapLoading<PasswordPolicy>(
        () => _repository.getPasswordComplexitySetting(),
        loadingSetter: (p0) => isLoadingPasswordPolicy = p0,
      ).then((state) {
        if (state is DataState<PasswordPolicy>) {
          passwordPolicy = state.data;
        }
        return state;
      });

  Future<ProviderStates> isTenantAvailable(String tenant) => _wrapLoading<int?>(
        () => _repository.isTenantAvailable(tenant),
        loadingSetter: (p0) => isLoadingCheckTenant = p0,
      ).then((state) {
        if (state is DataState<String>) {}
        return state;
      });

  Future<ProviderStates> registerTenant(
          String timezone, TenantRegestrition tenantRegestrition) =>
      _wrapLoading<Unit>(
        () => _repository.registerTenant(timezone, tenantRegestrition),
        loadingSetter: (p0) => isLoadingregisterTenant = p0,
      ).then((state) {
        if (state is DataState) {}
        return state;
      });

  Future<ProviderStates> authenticate(LoginModel loginModel) =>
      _wrapLoading<String?>(
        () => _repository.authenticate(loginModel),
        loadingSetter: (p0) => isLoadingauthenticate = p0,
      ).then((state) {
        if (state is DataState) {}
        return state;
      });
}
