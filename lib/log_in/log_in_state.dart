

abstract class LogInState {}

// initial state
class LogInInitialState extends LogInState {}

// loading state
class LogInLoadingState extends LogInState {}

// success state
class LogInSuccessState extends LogInState {}

// error state

class LogInErrorState extends LogInState {
  String errorMessage;
  LogInErrorState({required this.errorMessage});
}


