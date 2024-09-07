import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_client_mobile/src/domaine/entities/user.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/auth/retreive_user_connected_useCase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/auth/user_update_usecase.dart';
part 'authenticate_event.dart';
part 'authenticate_state.dart';

class AuthenticateBloc extends Bloc<AuthenticateEvent, AuthenticateState> {
  RetreiveUserConnectedUseCase retreiveUserConnectedUseCase;
  UserUpdateUsecase userUpdateUsecase;
  AuthenticateBloc(
      {required this.retreiveUserConnectedUseCase,
      required this.userUpdateUsecase})
      : super(AuthenticateInitial()) {
    on<LoadAuthenticateEvent>(_onLoadAuthenticateEvent);
    on<LoginAuthenticateEvent>(_onLoginAuthenticateEvent);
  }

  _onLoadAuthenticateEvent(
      LoadAuthenticateEvent event, Emitter<AuthenticateState> emit) async {
    emit(LoadingAuthenticate());

    var resultUser = await retreiveUserConnectedUseCase();
    resultUser.fold((l) {
      emit(UnAuthenticate());
    }, (r) => emit(Authenticated(r)));
  }

  _onLoginAuthenticateEvent(
      LoginAuthenticateEvent event, Emitter<AuthenticateState> emit) async {
    emit(LoadingAuthenticate());

    var result = await userUpdateUsecase(
        token: event.token,
        firstName: event.firstName,
        lastName: event.lastName);
    result.fold((l) {
      print(l);
    }, (r) {
      print('connected');
      emit(Authenticated(r));
    });
  }
}
