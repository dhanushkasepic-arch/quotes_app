import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/get_random_quote.dart';
import 'random_quote_event.dart';
import 'random_quote_state.dart';


class RandomQuoteBloc extends Bloc<RandomQuoteEvent, RandomQuoteState> {

  final GetRandomQuote getRandomQuote;
  //stores the USECASE that this BLoC will use.

  RandomQuoteBloc({required this.getRandomQuote}) //receives the USECASE through constructor injection
      : super(const RandomQuoteInitialState()){//gives the BLoC its initial state when it is created


    on<RandomQuoteRequestedEvent>((event, emit) async {
      emit(const RandomQuoteLoadingState());

      try {
        final quote = await getRandomQuote();
        
        emit(RandomQuoteSuccessState(quote: quote));
      } catch (e) {
        emit(RandomQuoteFailureState(message: e.toString()));
      }

    }, transformer: droppable());

  }

}