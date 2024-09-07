// ignore_for_file: must_be_immutable

part of 'authenticate_bloc.dart';

abstract class AuthenticateEvent extends Equatable {
  const AuthenticateEvent();

  @override
  List<Object> get props => [];
}

class LoadAuthenticateEvent extends AuthenticateEvent {
  const LoadAuthenticateEvent();

  @override
  List<Object> get props => [];
}

class LoginAuthenticateEvent extends AuthenticateEvent {
  String token;
  String firstName;
  String lastName;

  LoginAuthenticateEvent(
      {required this.token, required this.firstName, required this.lastName});
  /* final User? user;
  final UserDetails userDetails;
  const LoginAuthenticateEvent({this.user, required this.userDetails}); */

  @override
  List<Object> get props => [];
}

class ChangePasswordAuthenticationEvent extends AuthenticateEvent {
  ChangePasswordAuthenticationEvent(
      {required this.context, required this.oldPwd, required this.password});
  String oldPwd;
  String password;
  BuildContext context;

  @override
  List<Object> get props => [context, password];
}

class OnUpdateProfileEvent extends AuthenticateEvent {
  /* OnUpdateProfileEvent({required this.context, required this.user});
  User user;
  BuildContext context;

  @override
  List<Object> get props => [context, user]; */
}

class OnUpdateProfilePicEvent extends AuthenticateEvent {
  OnUpdateProfilePicEvent(this.chartNumber, this.fileBase64);
  String chartNumber;
  String fileBase64;

  @override
  List<Object> get props => [chartNumber, fileBase64];
}

class LogOutEvent extends AuthenticateEvent {
  BuildContext context;
  LogOutEvent(this.context);

  @override
  List<Object> get props => [];
}
