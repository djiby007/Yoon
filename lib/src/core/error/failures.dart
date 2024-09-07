// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  @override
  List<Object?> get props => [];
}

class ServerFailure extends Failure {
  
}

class ServerFailureMsg extends Failure {
  String msg;
  ServerFailureMsg(this.msg);
  @override
  List<Object?> get props => [msg];
}

class FirebaseFailure extends Failure {
  FirebaseFailure();
}

class AuthFailure extends Failure {
  String msg;
  AuthFailure(this.msg);

  @override
  List<Object?> get props => [msg];
}

class CodeAccessFailure extends Failure {
  String msg;
  CodeAccessFailure(this.msg);

  @override
  List<Object?> get props => [msg];
}

class NeedTwoStepsAuth extends Failure {}
