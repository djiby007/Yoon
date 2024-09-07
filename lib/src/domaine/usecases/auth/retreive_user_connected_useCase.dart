import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/entities/user.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/auth_repository.dart';

class RetreiveUserConnectedUseCase {
  AuthRepository authRepository;
  RetreiveUserConnectedUseCase(this.authRepository);

  Future<Either<Failure, User>> call() async {
    return authRepository.getConnectedUser();
  }
}
