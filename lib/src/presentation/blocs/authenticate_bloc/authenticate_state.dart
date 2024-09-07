// ignore_for_file: must_be_immutable

part of 'authenticate_bloc.dart';

abstract class AuthenticateState extends Equatable {
  const AuthenticateState();

  @override
  List<Object> get props => [];
}

class AuthenticateInitial extends AuthenticateState {}

class Authenticated extends AuthenticateState {
  Authenticated(this.user
      /*{ this.user,
      required this.userDetails,
      required this.userStream,
      required this.userDetailsrStream }*/
      );
  /* final User? user;
  final UserDetails userDetails;

  BehaviorSubject<User?> userStream;
  BehaviorSubject<UserDetails> userDetailsrStream; */
  User user;
  @override
  List<Object> get props => [];
}

class UnAuthenticate extends AuthenticateState {}

class LoadingAuthenticate extends AuthenticateState {}

class AuthenticateFailure extends AuthenticateState {
  AuthenticateFailure(this.message);

  String message;

  @override
  List<Object> get props => [];
}
