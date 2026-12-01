import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/random_quote/random_quote_bloc.dart';
import '../bloc/random_quote/random_quote_event.dart';
import '../bloc/random_quote/random_quote_state.dart';

class RandomQuotePage extends StatelessWidget {
  const RandomQuotePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<RandomQuoteBloc, RandomQuoteState>(
        builder: (context, state) {
          if (state is RandomQuoteInitialState) {
            return  Center(
              child: ElevatedButton(
                onPressed: () {
                  context.read<RandomQuoteBloc>().add(
                    const RandomQuoteRequestedEvent(),
                  );
                },
                child: Text('Get Random Quote'),
              )
            );
          }
          if(state is RandomQuoteLoadingState) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if(state is RandomQuoteSuccessState){
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text( ' ${state.quote.quote}'),
                  SizedBox(height: 10),
                  Text( ' ${state.quote.author}'),
                  ElevatedButton(
                    onPressed: () {
                      context.read<RandomQuoteBloc>().add(
                        const RandomQuoteRequestedEvent(),
                      );
                    },
                    child: Text('Get Random Quote'),
                  )

                ],
              ),
            );
          }
          if(state is RandomQuoteFailureState){
            return  Center(
              child: Text(state.message),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}