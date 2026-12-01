import 'package:equatable/equatable.dart';

import '../../../domain/entities/quote.dart';

abstract class QuotesState extends Equatable {
  const QuotesState();

  @override
  List<Object?> get props => [];
}

class QuotesInitialState extends QuotesState {
  const QuotesInitialState();
}

class QuotesLoadingState extends QuotesState {
  const QuotesLoadingState();
}

class QuotesLoadingMoreState extends QuotesState {

  final List<Quote> quotes;
  final bool hasMore;

  const QuotesLoadingMoreState({required this.quotes, required this.hasMore});

  @override
  List<Object?> get props => [quotes, hasMore];
}

class QuotesSuccessState extends QuotesState {
  final List<Quote> quotes;
  final bool hasMore;

  const QuotesSuccessState({required this.quotes, required this.hasMore});

  @override
  List<Object?> get props => [quotes, hasMore];
}

class QuotesFailureState extends QuotesState {
  final String message;

  const QuotesFailureState({required this.message});

  @override
  List<Object?> get props => [message];
}
