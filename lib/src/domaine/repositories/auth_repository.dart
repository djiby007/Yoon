import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/entities/user.dart';

abstract class AuthRepository {
  Future<Either<Failure, String>> login(String username);
  Future<Either<Failure, String>> otpValidation(
      {required String phoneNumber, required String otpCode});
  Future<Either<Failure, User>> userUpdate(
      {required String token,
      required String firstName,
      required String lastName});
  Future<Either<Failure, User>> getConnectedUser();
}
