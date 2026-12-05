import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_app/domain/usecases/check_session_use_case.dart';
import 'dart:async';
import 'package:quotes_app/presentation/bloc/session/session_event.dart';
import 'package:quotes_app/presentation/bloc/session/session_state.dart';

import '../../../domain/usecases/logout_use_case.dart';

class SessionBloc extends Bloc<SessionEvent, SessionState> {
  final CheckSessionUseCase checkSessionUseCase;

  final LogoutUseCase logoutUseCase;
  Timer? _sessionTimer;

  SessionBloc({required this.checkSessionUseCase, required this.logoutUseCase})
    : super(const SessionInitialState()) {
    on<SessionStartedEvent>((event, emit) {
      // Cancel any existing session timer.
      _sessionTimer?.cancel();

      final expiryDate = DateTime.fromMillisecondsSinceEpoch(
        event.expiresAt * 1000,
      );

      final remainingTime = expiryDate.difference(DateTime.now());

      if (remainingTime.isNegative || remainingTime == Duration.zero) {
        add(const SessionExpiredEvent());
        return;
      }

      _sessionTimer = Timer(remainingTime, () {
        add(const SessionExpiredEvent());
      });
      emit(const SessionAuthenticatedState());
    });

    on<LogoutEvent>((event, emit) async {
      _sessionTimer?.cancel();
      emit(const SessionLoadingState());

      try {
        await logoutUseCase();

        emit(const SessionUnauthenticatedState());
      } catch (e) {
        emit(const SessionUnauthenticatedState());
      }
    }, transformer: droppable());

    on<SessionExpiredEvent>((event, emit) async {
      _sessionTimer?.cancel();
      emit(const SessionLoadingState());
      try {
        await logoutUseCase();
        emit(const SessionUnauthenticatedState());
      } catch (e) {
        emit(const SessionUnauthenticatedState());
      }
    }, transformer: droppable());

    on<CheckSessionEvent>((event, emit) async {
      emit(const SessionLoadingState());

      try {
        await checkSessionUseCase();

        emit(const SessionAuthenticatedState());
      } catch (e) {
        emit(const SessionUnauthenticatedState());
      }
    }, transformer: droppable());
  }

  @override
  Future<void> close() {
    _sessionTimer?.cancel();
    return super.close();
  }
}
