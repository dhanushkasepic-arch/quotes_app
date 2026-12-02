import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:quotes_app/presentation/bloc/quotes/quotes_bloc.dart';
import 'package:quotes_app/presentation/bloc/quotes/quotes_state.dart';

import '../bloc/quotes/quotes_event.dart';

class QuotesPage extends StatefulWidget {
  const QuotesPage({super.key});

  @override
  State<QuotesPage> createState() => _QuotesPageState();
}

class _QuotesPageState extends State<QuotesPage> {

  final ScrollController _scrollController = ScrollController();



  @override
  void initState() {
    super.initState();
    context.read<QuotesBloc>().add(
      const QuotesRequestedEvent(),
    );

    _scrollController.addListener(() {

      final remaining =
          _scrollController.position.maxScrollExtent -
              _scrollController.position.pixels;

      print('Remaining: $remaining');




      if (remaining < 200 &&
          context.read<QuotesBloc>().state is QuotesSuccessState &&
          (context.read<QuotesBloc>().state as QuotesSuccessState).hasMore) {
        //This prevents unnecessary load-more requests when:
        // - A request is already in progress.
        // - All available quotes have been fetched.
        // - The user isn't near the bottom.


        context.read<QuotesBloc>().add(
          const QuotesLoadMoreRequestedEvent(),
        );
      }
    });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<QuotesBloc, QuotesState>(
        builder: (context, state) {
          if (state is QuotesInitialState) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is QuotesLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is QuotesSuccessState) {
            return ListView.builder(
              controller: _scrollController,
              itemCount: state.quotes.length,
                //how many list items to generate based on the number of quotes currently in the state.
                //state.quotes contains the accumulated list
              itemBuilder: (context, index) {
                final quote = state.quotes[index];

                return ListTile(
                  title: Text(quote.quote),
                  subtitle: Text(quote.author),
                  onTap: () {
                    context.push('/quotes/${quote.id}');
                  },
                );
              },
            );
          }

          if (state is QuotesLoadingMoreState) {
            return ListView.builder(
              controller: _scrollController,
              itemCount: state.quotes.length + 1,
              itemBuilder: (context, index) {
                if (index == state.quotes.length) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                final quote = state.quotes[index];

                return ListTile(
                  title: Text(quote.quote),
                  subtitle: Text(quote.author),
                  onTap: () {
                    context.push('/quotes/${quote.id}');
                  },
                );
              },
            );
          }

          if (state is QuotesFailureState) {
            return Center(child: Text(state.message));
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose(); //gets rid of the scroll controller 
    super.dispose();
  }
}
