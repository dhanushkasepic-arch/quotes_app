import 'package:equatable/equatable.dart';


abstract class QuotesEvent extends Equatable {
  const QuotesEvent();

  @override
  List<Object?> get props => [];
}

class QuotesRequestedEvent extends QuotesEvent {
  const QuotesRequestedEvent();
}

class QuotesLoadMoreRequestedEvent extends QuotesEvent {
  const QuotesLoadMoreRequestedEvent();
}