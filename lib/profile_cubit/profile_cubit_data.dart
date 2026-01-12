import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:english_with_chadan/profile_cubit/profile_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileCubitData extends Cubit<ProfileCubitState> {
  ProfileCubitData() : super(InitialProfileState());

  // event

  void fetchData() async {
    emit(LoadingProfileState());

    try {
      var prefes = await SharedPreferences.getInstance();
      String? docId = prefes.getString("userId");
      print("user id : $docId");
      if (docId != null) {
        CollectionReference users = FirebaseFirestore.instance.collection(
          'UserData',
        );
        DocumentSnapshot documentSnapshot = await users.doc(docId).get();

        var userData = documentSnapshot.data() as Map<String, dynamic>;
        emit(LoadedProfileState(myDataLoaded: userData));
      }
    } on FirebaseException catch (e) {
      if (e.code == 'network-request-failed') {
        emit(ErrorProfileState(errorMsg: "No Internet"));
      } else {
        emit(
          ErrorProfileState(errorMsg: "Something went wrong : ${e.message}"),
        );
      }
    } catch (e) {
      ErrorProfileState(errorMsg: "Please try again : ${e}");
    }
  }
}
