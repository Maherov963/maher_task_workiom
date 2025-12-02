import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:maher_test/core/configs/network.dart';
import 'package:maher_test/core/utils/api_client.dart';
import '../../data/datasourses/auth_remote.dart';
import '../../data/repo/auth_repo.dart';
import 'auth_notifier.dart';

final networkProvider = Provider<NetworkInfo>((ref) {
  return NetworkInfoImpl();
});
final clientProvider = Provider<http.Client>((ref) {
  return http.Client();
});
final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(client: ref.watch(clientProvider));
});

// Remote Data Source
final _authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSourceImpl(ref.watch(apiClientProvider));
});

// Repository
final _authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    ref.watch(networkProvider),
    ref.watch(_authRemoteDataSourceProvider),
  );
});

// Auth Notifier (Main Provider)
final authNotifierProvider = ChangeNotifierProvider<AuthNotifier>(
  (ref) => AuthNotifier(ref.watch(_authRepositoryProvider)),
);
