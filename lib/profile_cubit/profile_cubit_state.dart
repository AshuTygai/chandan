abstract class ProfileCubitState {}

class InitialProfileState extends ProfileCubitState {}

class LoadingProfileState extends ProfileCubitState {}

class LoadedProfileState extends ProfileCubitState {
  Map<String, dynamic> myDataLoaded;
  LoadedProfileState({required this.myDataLoaded});
}

class ErrorProfileState extends ProfileCubitState {
  String errorMsg;
  ErrorProfileState({required this.errorMsg});
}

