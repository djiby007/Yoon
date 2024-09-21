import 'package:dio/dio.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/utils/utils_function.dart';

class AuthDatasource {
  Dio dio;
  AuthDatasource(this.dio);

  Future<String> signIn(String username) async {
    final response = await dio.post('/otp/login', data: {"username": username});
    var json = response.data;
    String phoneNumber = json['phoneNumber'];
    return phoneNumber;
  }

  Future<String> otpValidation(
      {required String phoneNumber, required String otpCode}) async {
    dio.options.headers = await getDeviceInfo(sl());
    final response = await dio.post('/otp/validation',
        data: {"otpCode": "070121", "phoneNumber": phoneNumber});
    var json = response.data;
    String token = json['id_token'];
    return token;
  }

  Future<String> userUpdate(
      {required String token,
      required String firstName,
      required String lastName}) async {
    dio.options.headers['Authorization'] = 'Bearer $token';
    final response = await dio.put('/user/update',
        data: {"firstName": firstName, "lastName": lastName, "email": ""});
    var json = response.data;
    String login = json['login'];
    return login;
  }
}
