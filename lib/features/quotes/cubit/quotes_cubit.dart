import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_app/features/quotes/cubit/quotes_state.dart';
import '../data/quotes_data.dart';

class QuotesCubit extends Cubit<QuotesStates> {
  QuotesCubit() : super(QuotesInitialState());

  bool started = false;
  int currentIndex = 0;

  void startQuotes() {
    started = true;
    emit(QuotesStartedState());
  }

  void showNextQuote() {
    if (currentIndex < quotes.length - 1) {
      currentIndex++;
    } else {
      currentIndex = 0; // restart
    }
    emit(QuotesNextQuoteState());
  }
}
