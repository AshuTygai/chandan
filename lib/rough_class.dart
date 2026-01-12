import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePicks extends StatefulWidget {
  ImagePicks({super.key});

  @override
  State<ImagePicks> createState() => _ImagePicksState();
}

class _ImagePicksState extends State<ImagePicks> {
  File? _images;

  var imagePicker = ImagePicker();

  void getImage() async {
    final pickedImage = await imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      setState(() {
        _images = File(pickedImage.path);
      });
    } else {
      print("No Image selected");
    }
  }

  void uploadImage() async {
    var currTime = DateTime.now().microsecondsSinceEpoch;
    final storage = FirebaseStorage.instance;
    // Create a storage reference from our app
    final storageRef = FirebaseStorage.instance.ref();

    // Create a reference to 'images/mountains.jpg'
    final ImagesRef = storageRef.child("images/paymentImage/ima_${currTime}");

    try {
      await ImagesRef.putFile(File(_images!.path)).then(((value) async {
        var dartUrl = await ImagesRef.getDownloadURL();
        var firestore = FirebaseFirestore.instance;
        await firestore.collection("userData").doc("mjhTBkrp8NrTMpx7Sxkl").set({
          "$currTime": dartUrl,

        } , SetOptions(merge: true));

      }));
    } on FirebaseException catch (e) {
      print("${e.message}");
    } catch (e) {
      print("${e} 'not add' ");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _images == null
              ? Center(child: Text("No Image Selected"))
              : Center(child: Image.file(_images!, width: 200, height: 300)),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              uploadImage();
            },
            child: Text("Upload file"),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          getImage();
        },
        child: Icon(Icons.photo),
      ),
    );
  }
}

