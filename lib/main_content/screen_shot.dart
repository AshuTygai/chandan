import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:english_with_chadan/main_content/home_screen.dart';
import 'package:english_with_chadan/payment_scanner_add/payment_scanner_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import '../payment_scanner_add/payment_scanner_state.dart';

class ScreenShot extends StatefulWidget {
  ScreenShot({super.key});

  @override
  State<ScreenShot> createState() => _ScreenShotState();
}

class _ScreenShotState extends State<ScreenShot> {
  File? images;
  var imagePicker = ImagePicker();

  void getImage() async {
    var imagePath = await imagePicker.pickImage(source: ImageSource.gallery);

    if (imagePath != null) {
      var imagesFilePath = File(imagePath.path);

      final compressed = await FlutterImageCompress.compressAndGetFile(
        imagesFilePath.path,
        "${imagesFilePath.path}_compressed.jpg",
        quality: 75,
        minWidth: 1080,
        minHeight: 1080,
      );

      setState(() {
        if (compressed != null) {
          setState(() {
            images = File(compressed.path);
          });
        } else {
          setState(() {
            images = imagesFilePath;
          });
        }
      });
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PaymentScannerCubit, PaymentScannerState>(
      listener: (context, state) {
        if (state is LoadingPaymentScannerState) {
          showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) {
              return Center(
                child: CircularProgressIndicator(color: Colors.yellow),
              );
            },
          );
        }
        if (state is ErrorPaymentScannerState) {
          Navigator.pop(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("${state.errorMessage}")));
        }
        if (state is AddPaymentScannerSuccessState) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => HomeScreen(chnageIndex: 3)),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.yellow,
          title: Icon(Icons.arrow_back, color: Colors.black),

          toolbarHeight: 0,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(70),
            child: Container(
              height: 70,
              width: double.infinity,
              color: Colors.white,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Icon(Icons.arrow_back),
                ),
              ),
            ),
          ),
        ),
        body: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                Text(
                  "Upload Payment ScreenShot",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Text(
                  "Select and Upload your payment screenshot from the gallery.",
                  style: TextStyle(fontSize: 15),
                ),
                SizedBox(height: 40),
                DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    radius: Radius.circular(10),
                    dashPattern: [4, 4],
                    color: Colors.grey,
                  ),
                  child: SizedBox(
                    height: 300,
                    width: double.infinity,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        images == null
                            ? Container(
                                height: 80,
                                width: 80,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.grey.shade200,
                                ),
                                child: Icon(
                                  Icons.cloud_upload,
                                  size: 50,
                                  color: Colors.grey,
                                ),
                              )
                            : Image.file(
                                images!,
                                width: 300,
                                height: 200,

                                frameBuilder: (context, child, frame, loaded) {
                                  if (frame == null) {
                                    return Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  }
                                  return child;
                                },
                              ),

                        SizedBox(height: 30),
                        ElevatedButton(
                          onPressed: () {
                            getImage();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.yellow.shade200,
                            foregroundColor: Colors.black,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          child: images == null
                              ? Text(
                                  "Open Gallery",
                                  style: TextStyle(fontSize: 18),
                                )
                              : Text(
                                  "Change Another photo",
                                  style: TextStyle(fontSize: 18),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),

                Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: images != null
                        ? () {
                            BlocProvider.of<PaymentScannerCubit>(
                              context,
                            ).addPaymentDataINFirebase(images!);
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: images == null
                          ? Colors.grey.shade400
                          : Colors.yellow.shade400,
                      foregroundColor: images == null
                          ? Colors.white
                          : Colors.black,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: Text("Continue", style: TextStyle(fontSize: 18)),
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

