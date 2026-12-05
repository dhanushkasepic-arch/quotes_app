import 'package:equatable/equatable.dart';

abstract class SessionEvent extends Equatable {
  const SessionEvent();
  @override
  List<Object?> get props => [];
}

class CheckSessionEvent extends SessionEvent {
  const CheckSessionEvent();
}

class SessionStartedEvent extends SessionEvent {
  final int expiresAt;
  const SessionStartedEvent({required this.expiresAt});

  @override
  List<Object?> get props => [expiresAt];
}

class LogoutEvent extends SessionEvent {
  const LogoutEvent();
}

class SessionExpiredEvent extends SessionEvent {
  const SessionExpiredEvent();
}
