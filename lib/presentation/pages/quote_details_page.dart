import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_app/presentation/bloc/quote_details/quote_details_bloc.dart';
import 'package:quotes_app/presentation/bloc/quote_details/quote_details_state.dart';

import '../bloc/quote_details/quote_details_event.dart';


class QuoteDetailsPage extends StatelessWidget {
   QuoteDetailsPage({super.key});
  int testID=1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<QuoteDetailsBloc, QuoteDetailsState>(
        builder: (context, state) {
          if (state is QuoteDetailsInitialState) {
            return  Center(
                child: ElevatedButton(
                  onPressed: () {
                    context.read<QuoteDetailsBloc>().add(
                      QuoteDetailsRequestedEvent(id: testID),
                    );
                  },
                  child: Text('Get Quote Details'),
                )
            );
          }
          if(state is QuoteDetailsLoadingState) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if(state is QuoteDetailsSuccessState){
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text( ' ${state.quote.quote}'),
                  SizedBox(height: 10),
                  Text( ' ${state.quote.author}'),
                  ElevatedButton(
                    onPressed: () {
                      context.read<QuoteDetailsBloc>().add(
                         QuoteDetailsRequestedEvent(id: testID),

                      );
                      testID+=1;
                    },
                    child: Text('Get Quote Details'),
                  )

                ],
              ),
            );
          }
          if(state is QuoteDetailsFailureState){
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