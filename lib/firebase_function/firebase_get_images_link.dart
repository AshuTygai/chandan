import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseGetImagesLink {
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  // ek method banye ge okay

  Future<Map<String, dynamic>> getImageLink() async {
    try {
      CollectionReference collectionReference = firestore.collection(
        "Home_banners",
      );

      DocumentSnapshot documentSnapshot = await collectionReference
          .doc("PxZkiiTWooatZpP8w9pe")
          .get();

      Map<String, dynamic> data =
          documentSnapshot.data() as Map<String, dynamic>;

      return data;
    } catch (e) {
      return {};
    }
  }
}
