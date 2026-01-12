import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:english_with_chadan/payment_scanner_add/payment_scanner_state.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PaymentScannerCubit extends Cubit<PaymentScannerState> {
  PaymentScannerCubit() : super(InitialPaymentScannerState());

  void addPaymentDataINFirebase(File images) async {
    emit(LoadingPaymentScannerState());

    var prefes = await SharedPreferences.getInstance();
    var imagePath = prefes.getString("userId");

    var currTime = DateTime.now().microsecondsSinceEpoch;

    final storage = FirebaseStorage.instance;

    // Create a storage reference from our app
    final storageRef = storage.ref();

    final imagesRef = storageRef.child(
      "images/payment_images/$imagePath _${currTime}",
    );

    try {
      await imagesRef.putFile(File(images.path)).then(((value) async {
        var dartUrl = await imagesRef.getDownloadURL();
        var prefes = await SharedPreferences.getInstance();
        var id = prefes.getString("userId");
        var firestore = FirebaseFirestore.instance;
        await firestore.collection("UserData").doc(id).set({
          "$currTime": dartUrl,
        }, SetOptions(merge: true));
      }));

      emit(AddPaymentScannerSuccessState());
    } on FirebaseException catch (e) {
      if (e.code == 'network-request-failed') {
        emit(ErrorPaymentScannerState(errorMessage: "No Internet"));
      } else {
        emit(
          ErrorPaymentScannerState(
            errorMessage: "Login failed : Please check your email and password",
          ),
        );
      }
    } catch (e) {
      ErrorPaymentScannerState(errorMessage: "Failed to add : $e");
    }
  }
}

