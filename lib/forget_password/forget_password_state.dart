
abstract class ForgetPasswordState {}

// initial state
class ForgetPasswordInitialState extends ForgetPasswordState {}

// loading state
class ForgetPasswordLoadingState extends ForgetPasswordState {}

// success state
class ForgetPasswordSuccessState extends ForgetPasswordState {}

// error state

class ForgetPasswordErrorState extends ForgetPasswordState {
  String errorMessage;
  ForgetPasswordErrorState({required this.errorMessage});
}
 