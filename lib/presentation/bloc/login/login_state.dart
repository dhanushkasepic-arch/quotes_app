import 'package:equatable/equatable.dart';
import 'package:quotes_app/domain/entities/login_response.dart';

abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

class LoginInitialState extends LoginState {
  const LoginInitialState();
}

class LoginLoadingState extends LoginState {
  const LoginLoadingState();
}

class LoginSuccessState extends LoginState {
  final LoginResponse loginResponse;

  const LoginSuccessState({required this.loginResponse});

  @override
  List<Object?> get props => [loginResponse];
}

class LoginFailureState extends LoginState {
  final String message;

  const LoginFailureState({required this.message});

  @override
  List<Object?> get props => [message];
}
