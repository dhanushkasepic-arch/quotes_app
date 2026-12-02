
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/get_quotes.dart';
import 'quotes_event.dart';
import 'quotes_state.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';

class QuotesBloc extends Bloc<QuotesEvent, QuotesState> {
  final GetQuotes getQuotes;
  int skip = 0;
  final int limit = 10;

  QuotesBloc({required this.getQuotes})
      : super(const QuotesInitialState()) {

    on<QuotesRequestedEvent>((event, emit) async {
      emit(const QuotesLoadingState());
      skip = 0;//inial request should always start at zero

      try {
        final quotes = await getQuotes(limit: limit, skip: skip);

        skip += quotes.length;

        emit(QuotesSuccessState(
          quotes: quotes,
          hasMore: quotes.length == limit,
        ));
      } catch (e) {
        emit(QuotesFailureState(message: e.toString()));
      }
    });

    on<QuotesLoadMoreRequestedEvent>((event, emit) async {

      if (state is! QuotesSuccessState) return;
      // state is the BLoC's current state.
      // if state is not QuotesSuccessState
      // return stops the handler if we don't currently have a successful list.

      final currentState = state as QuotesSuccessState;
      final currentQuotes = currentState.quotes;

      if (!currentState.hasMore) return;
      // if hasMore is false, we stop here

      emit(QuotesLoadingMoreState(
        quotes: currentQuotes,
        hasMore: currentState.hasMore,
      ));

      try {
        final newQuotes = await getQuotes(
          limit: limit,
          skip: skip,
        );

        final updatedQuotes = [...currentQuotes, ...newQuotes];

        // The ... operator is called the spread operator.
        // ...currentQuotes inserts all existing quotes.
        //...newQuotes inserts all newly fetched quotes.
        //ex:
        // currentQuotes = [quote1, quote2, quote3];
        // newQuotes = [quote4, quote5, quote6];

        skip += newQuotes.length;

        final hasMore = newQuotes.length == limit;

        // has more is ture if newQuotes length is equal to the limit,
        // during a successful request

        //If we receive 10 quotes, another page might exist.
        //If we receive fewer than 10, we've reached the end.
        //If we receive zero, we've definitely reached the end.

        emit(QuotesSuccessState(
          quotes: updatedQuotes,
          hasMore: hasMore,
        ));

      } catch (e) {
        emit(QuotesSuccessState(
          quotes: currentQuotes,
          hasMore: currentState.hasMore,
        ));


        print(e);
      }
    } , transformer: droppable());


  }
}
