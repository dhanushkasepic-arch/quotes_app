import '../../domain/entities/quote.dart';

class QuoteModel extends Quote {

 // QuoteModel represents quote data in a form that can be exchanged with external sources.
  //It understands how to convert API JSON into an object.
  QuoteModel({
    required super.id,
    required super.quote,
    required super.author,
  });

  factory QuoteModel.fromJson(Map<String, dynamic> json) {
    return QuoteModel(
      id: json['id'],
      quote: json['quote'],
      author: json['author'],
    );
  }
}

// Single Responsibility Principle (SRP):
// Quote defines the domain entity, while QuoteModel handles
// converting external JSON data into a Quote object.