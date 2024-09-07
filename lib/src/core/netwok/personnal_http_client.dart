import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract class PersonnalHttpClient<T> {
  T get connection;
}

class DioPersonnalHttpClientImpl extends PersonnalHttpClient<Dio> {
  late Dio dio;
  DioPersonnalHttpClientImpl(this.dio) {
    dio.options.baseUrl = dotenv.get('BASEURL');
    (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      HttpClient client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };
    dio.options.headers['accept'] = 'application/Json';
    dio.options.headers['Content-Type'] = 'application/x-www-form-urlencoded';
  }

  @override
  Dio get connection => dio;
}

