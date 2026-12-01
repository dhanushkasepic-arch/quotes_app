import 'package:equatable/equatable.dart';

import '../../../domain/entities/quote.dart';

abstract class RandomQuoteState extends Equatable {
  const RandomQuoteState();

  @override
  List<Object?> get props => [];
}

class RandomQuoteInitialState extends RandomQuoteState {
  const RandomQuoteInitialState();
}

class RandomQuoteLoadingState extends RandomQuoteState {
  const RandomQuoteLoadingState();
}

class RandomQuoteSuccessState extends RandomQuoteState {
  final Quote quote;

  const RandomQuoteSuccessState({required this.quote});

  // Equatable uses the Quote OBJECT to compare success states.
  // but it compares the values inside the object, not the object itself.
  @override
  List<Object?> get props => [quote];
}

class RandomQuoteFailureState extends RandomQuoteState {
  final String message;

  const RandomQuoteFailureState({required this.message});

  @override
  List<Object?> get props => [message];
}
