

abstract class SignUpState {}

// initial state
class SignUpInitialState extends SignUpState {}

// loading state
class SignUpLoadingState extends SignUpState {}

// success state
class SignUpSuccessState extends SignUpState {}

// error state

class SignUpErrorState extends SignUpState {
  String errorMessage;
  SignUpErrorState({required this.errorMessage});
}
