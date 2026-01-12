import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseGetScannerLink {
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  // ek method banye ge okay

  Future<Map<String, dynamic>> getScannerLink() async {
    try {
      CollectionReference collectionReference = firestore.collection(
        "payment_scanner",
      );

      DocumentSnapshot documentSnapshot = await collectionReference
          .doc("aLBGRbutVJnZb4emkXEd")
          .get();

      Map<String, dynamic> data =
      documentSnapshot.data() as Map<String, dynamic>;

      return data;
    } catch (e) {
      return {};
    }
  }
}

