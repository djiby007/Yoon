import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/entities/user.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/auth_repository.dart';

class UserUpdateUsecase {
  AuthRepository authRepository;
  UserUpdateUsecase(this.authRepository);

  Future<Either<Failure, User>> call(
      {required String token,
      required String firstName,
      required String lastName}) async {
    return authRepository.userUpdate(
        token: token, firstName: firstName, lastName: lastName);
  }
}
