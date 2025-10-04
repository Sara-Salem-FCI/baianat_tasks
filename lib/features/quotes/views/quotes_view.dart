import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/quotes_cubit.dart';
import '../cubit/quotes_state.dart';
import '../data/quotes_data.dart';

class QuoteScreen extends StatelessWidget {
  const QuoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => QuotesCubit(),
      child: BlocConsumer<QuotesCubit, QuotesStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = context.read<QuotesCubit>();

          return Scaffold(
            body: Center(
              child: GestureDetector(
                onTap: () {
                  if (!cubit.started) {
                    cubit.startQuotes();
                  } else {
                    cubit.showNextQuote();
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.all(40.0),
                  child: cubit.started
                      ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              quotes[cubit.currentIndex]["quote"]!,
                              style: const TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              quotes[cubit.currentIndex]["author"]!,
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      Row(
                        children: [
                          cubit.currentIndex == 0
                              ? const Text(
                            "Tap for more",
                            style: TextStyle(
                              color: Colors.black54,
                              fontSize: 15,
                            ),
                          )
                              : const SizedBox(),
                          const Spacer(),
                          Text(
                            "${cubit.currentIndex + 1}",
                            style: const TextStyle(
                                fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "/${quotes.length}",
                          ),
                        ],
                      )
                    ],
                  )
                      : const Text(
                    "Tap to get inspired",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
