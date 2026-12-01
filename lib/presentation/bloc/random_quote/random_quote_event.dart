import 'package:equatable/equatable.dart';


abstract class RandomQuoteEvent extends Equatable {
  const RandomQuoteEvent();

  @override
  List<Object?> get props => [];
}

class RandomQuoteRequestedEvent extends RandomQuoteEvent {
  const RandomQuoteRequestedEvent();
}


