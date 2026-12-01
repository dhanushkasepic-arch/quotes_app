import 'package:equatable/equatable.dart';

abstract class QuoteDetailsEvent extends Equatable {
  const QuoteDetailsEvent();

  @override
  List<Object?> get props => [];
}

class QuoteDetailsRequestedEvent extends QuoteDetailsEvent {
  final int id;
  const QuoteDetailsRequestedEvent({required this.id});
  @override
  List<Object?> get props => [id];
}
