import 'package:equatable/equatable.dart';

abstract class SessionState extends Equatable {
  const SessionState();

  @override
  List<Object?> get props => [];
}

class SessionInitialState extends SessionState {
  const SessionInitialState();
}

class SessionLoadingState extends SessionState {
  const SessionLoadingState();
}

class SessionAuthenticatedState extends SessionState {
  const SessionAuthenticatedState();
}

class SessionUnauthenticatedState extends SessionState {
  const SessionUnauthenticatedState();
}
