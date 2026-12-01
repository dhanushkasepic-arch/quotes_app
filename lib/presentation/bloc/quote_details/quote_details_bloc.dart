import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/get_quote_by_id.dart';

import 'quote_details_event.dart';
import 'quote_details_state.dart';

class QuoteDetailsBloc extends Bloc<QuoteDetailsEvent, QuoteDetailsState> {
  final GetQuoteById getQuoteById;

  QuoteDetailsBloc({required this.getQuoteById})
    : super(const QuoteDetailsInitialState()) {
    on<QuoteDetailsRequestedEvent>((event, emit) async {
      emit(const QuoteDetailsLoadingState());

      try {
        final quote = await getQuoteById(id: event.id);

        emit(QuoteDetailsSuccessState(quote: quote));
      } catch (e) {
        emit(QuoteDetailsFailureState(message: e.toString()));
      }
    }, transformer: restartable());
  }
}
