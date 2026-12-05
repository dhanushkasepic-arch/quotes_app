import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_app/domain/usecases/register_usecase.dart';
import 'package:quotes_app/presentation/bloc/register/register_event.dart';
import 'package:quotes_app/presentation/bloc/register/register_state.dart';
import 'package:dio/dio.dart';

class RegisterBloc extends Bloc<RegisterEvent,RegisterState>{
  final RegisterUseCase registerUseCase;

  RegisterBloc({required this.registerUseCase})
  :super(const RegisterInitialState()){
    on<RegisterRequestedEvent>((event, emit) async {
      emit(const RegisterLoadingState());

      try {
        await registerUseCase(
          email: event.email,
          password: event.password,
        );

        emit(const RegisterSuccessState());
      } catch (e) {
        emit(RegisterFailureState(message: e.toString()));
      }
    }, transformer: droppable());
  }

}




