import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/auth_repository.dart';

class OtpvalidationUsecase {
  AuthRepository authRepository;
  OtpvalidationUsecase(this.authRepository);

  Future<Either<Failure, String>> call(
      {required String phoneNumber, required String otpCode}) async {
    return authRepository.otpValidation(
        phoneNumber: phoneNumber, otpCode: otpCode);
  }
}
