abstract class ResendState {}

class ResendInitialState extends ResendState {}

class ResendRunningState extends ResendState {
  final int remainingSeconds;

  ResendRunningState(this.remainingSeconds);
}

class ResendCompletedState extends ResendState {}
