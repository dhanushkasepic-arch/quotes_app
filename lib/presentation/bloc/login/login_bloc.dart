import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_app/domain/usecases/login_usecase.dart';

import 'package:quotes_app/presentation/bloc/login/login_event.dart';
import 'package:quotes_app/presentation/bloc/login/login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;

  LoginBloc({required this.loginUseCase}) : super(const LoginInitialState()) {
    on<LoginRequestedEvent>((event, emit) async {
      emit(const LoginLoadingState());

      try {
        final loginResponse = await loginUseCase(
          email: event.email,
          password: event.password,
        );

        emit(LoginSuccessState(loginResponse: loginResponse));
      } catch (e) {
        emit(LoginFailureState(message: e.toString()));
      }
    }, transformer: droppable());
  }
}
