import 'package:train_api/constant/app_constant.dart';
import 'package:train_api/services/auth_api_service.dart';

class AuthRepo {
  final AuthApiService apiService;
  AuthRepo(this.apiService);
  Future<void> login({
    required String username,
    required String password,
  }) async {
    await apiService.post(
      AppConstant.authBaseUrl,
      AppConstant.endpointLogin,
      body: {'username': username, 'password': password},
    );
  }
}
