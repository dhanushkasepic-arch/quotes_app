import 'package:equatable/equatable.dart';

import '../../../domain/entities/quote.dart';

abstract class QuoteDetailsState extends Equatable {
  const QuoteDetailsState();

  @override
  List<Object?> get props => [];
}

class QuoteDetailsInitialState extends QuoteDetailsState {
  const QuoteDetailsInitialState();
}

class QuoteDetailsLoadingState extends QuoteDetailsState {
  const QuoteDetailsLoadingState();
}

class QuoteDetailsSuccessState extends QuoteDetailsState {
  final Quote quote;

  const QuoteDetailsSuccessState({required this.quote});

  @override
  List<Object?> get props => [quote];
}

class QuoteDetailsFailureState extends QuoteDetailsState {
  final String message;

  const QuoteDetailsFailureState({required this.message});

  @override
  List<Object?> get props => [message];
}
