import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_app/features/resend_button/cubit/resend_state.dart';

class ResendCubit extends Cubit<ResendState> {
  ResendCubit() : super(ResendInitialState());

  StreamSubscription<int>? _timerSubscription;

  void startTimer() {
    emit(ResendRunningState(60));

    _timerSubscription?.cancel();

    _timerSubscription = Stream<int>.periodic(
      const Duration(seconds: 1),
          (x) => 59 - x,
    ).take(60).listen((remaining) {
      emit(ResendRunningState(remaining));
    }, onDone: () {
      emit(ResendCompletedState());
    });
  }

  @override
  Future<void> close() {
    _timerSubscription?.cancel();
    return super.close();
  }
}
