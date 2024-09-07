import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/core/local/local_storage.dart';
import 'package:flutter_client_mobile/src/data/datasources/auth_datasource.dart';
import 'package:flutter_client_mobile/src/domaine/entities/user.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository {
  LocalStorage localStorage;
  AuthDatasource authDatasource;

  AuthRepositoryImpl(
      {required this.localStorage, required this.authDatasource});

  @override
  Future<Either<Failure, String>> login(String username) async {
    try {
      String phoneNumber = await authDatasource.signIn(username);

      return Right(phoneNumber);
    } on DioException {
      //      var json = e.response;
      return Left(AuthFailure('error'));
    } catch (_) {
      localStorage.removeAll();
      return Left(AuthFailure('Non Authentifié'));
    }
  }

  @override
  Future<Either<Failure, String>> otpValidation(
      {required String phoneNumber, required String otpCode}) async {
    try {
      String token = await authDatasource.otpValidation(
          phoneNumber: phoneNumber, otpCode: otpCode);
      return Right(token);
    } on DioException {
      //      var json = e.response;
      return Left(AuthFailure('error'));
    } catch (_) {
      localStorage.removeAll();
      return Left(AuthFailure('Code Erroné'));
    }
  }

  @override
  Future<Either<Failure, User>> getConnectedUser() async {
    try {
      //localStorage.removeAll();
      var token = localStorage.getToken();
      var user = localStorage.getUser();
      //print(token);
      if (token != null && user != null) {
        var user = User.fromJson(jsonDecode(localStorage.getUser()));
        //var data = {'user': user, 'user_details': userDetails};
        return Right(user);
      }
      localStorage.removeAll();
      return Left(AuthFailure('Non Authentifié'));
    } catch (_) {
      localStorage.removeAll();
      return Left(AuthFailure('Non Authentifié'));
    }
  }

  @override
  Future<Either<Failure, User>> userUpdate(
      {required String token,
      required String firstName,
      required String lastName}) async {
    try {
      String login = await authDatasource.userUpdate(
          token: token, firstName: firstName, lastName: lastName);

      await localStorage.setToken(token);
      var user =
          User(firstName: firstName, lastName: lastName, phoneNumber: login);
      await localStorage.setUser(jsonEncode(user.toJson()));

      return Right(user);
    } on DioException {
      //      var json = e.response;
      return Left(AuthFailure('error'));
    } catch (_) {
      localStorage.removeAll();
      return Left(AuthFailure('Code Erroné'));
    }
  }
}
