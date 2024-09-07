import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/auth_repository.dart';

class SigninUsecase {
  AuthRepository authRepository;
  SigninUsecase(this.authRepository);

  Future<Either<Failure, String>> call(String username) async {
    return authRepository.login(username);
  }
}
