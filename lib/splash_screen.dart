import 'dart:async';
import 'dart:math';
import 'package:english_with_chadan/main_content/home_screen.dart';
import 'package:english_with_chadan/on_boarding/log_in/log_in_floe_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'firebase_function/firebase_get_images_link.dart';
import 'images_url.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  Map<String, dynamic> getLink = {};
  AnimationController? animationController;
  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    animationController!.repeat();
    firebasegetImagesLink();
    Timer(Duration(milliseconds: 1500), () async {
      var prefes = await SharedPreferences.getInstance();

      String? data = prefes.getString("userId");


      if (data != null && data.isNotEmpty) {
          var result =  await Purchases.logIn(data);
          print(result);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LogInFlowWrapper()),
        );
      }
    });
  }

  @override
  void dispose() {
    animationController!.dispose();
    super.dispose();
  }

  void firebasegetImagesLink() async {
    getLink = await FirebaseGetImagesLink().getImageLink();
    ImageUrl.imageBanners = getLink;

    // await Future.wait([
    //   precacheImage(
    //     NetworkImage(ImageUrl.imageBanners["Image_url_first"]),
    //     context,
    //   ),
    //   precacheImage(
    //     NetworkImage(ImageUrl.imageBanners["image_url_second"]),
    //     context,
    //   ),
    //   precacheImage(
    //     NetworkImage(ImageUrl.imageBanners["image_url_third"]),
    //     context,
    //   ),
    // ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Image.asset(
                  ImageUrl.imageSplashScreen,
                  width: double.infinity,
                ),
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              child: SizedBox(
                height: 100,
                child: Column(
                  children: [
                    AnimatedBuilder(
                      animation: animationController!,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: animationController!.value * (2 * pi),

                          child: Icon(
                            Icons.star,
                            size: 35,
                            color: Colors.black,
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Loading...",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

