abstract class PaymentScannerState {}

class InitialPaymentScannerState extends PaymentScannerState {}

class LoadingPaymentScannerState extends PaymentScannerState {}

class AddPaymentScannerSuccessState extends PaymentScannerState {}

class ErrorPaymentScannerState extends PaymentScannerState {
  String errorMessage;
  ErrorPaymentScannerState({required this.errorMessage});
}
