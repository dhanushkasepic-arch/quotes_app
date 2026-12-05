import 'package:equatable/equatable.dart';

abstract class RegisterEvent extends Equatable {
  const RegisterEvent();
  @override
  List<Object?> get props => [];
}

class RegisterRequestedEvent extends RegisterEvent {
  final String email;
  final String password;

  const RegisterRequestedEvent({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}
