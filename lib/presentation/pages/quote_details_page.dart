import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_app/presentation/bloc/quote_details/quote_details_bloc.dart';
import 'package:quotes_app/presentation/bloc/quote_details/quote_details_state.dart';

import '../bloc/quote_details/quote_details_event.dart';

class QuoteDetailsPage extends StatefulWidget {
  final int id;

  const QuoteDetailsPage({super.key, required this.id});
  @override
  State<QuoteDetailsPage> createState() => _QuoteDetailsPageState();
}

class _QuoteDetailsPageState extends State<QuoteDetailsPage> {
  @override
  void initState() {
    super.initState();
    context.read<QuoteDetailsBloc>().add(
      QuoteDetailsRequestedEvent(id: widget.id),
    );

    //initState() runs when the page's state is first created.
    // context.read<QuoteDetailsBloc>() gets the existing BLoC without subscribing to it.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<QuoteDetailsBloc, QuoteDetailsState>(
        builder: (context, state) {
          if (state is QuoteDetailsInitialState) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is QuoteDetailsLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is QuoteDetailsSuccessState) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(' ${state.quote.quote}'),
                  SizedBox(height: 10),
                  Text(' ${state.quote.author}'),
                ],
              ),
            );
          }
          if (state is QuoteDetailsFailureState) {
            return Center(child: Text(state.message));
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
