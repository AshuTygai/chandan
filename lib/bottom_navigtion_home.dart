import 'package:english_with_chadan/shimmer/shimmer_box.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'firebase_function/firebase_scanner_image.dart';
import 'images_url.dart';
import 'main_content/more_details.dart';

class BottomNavigtionHome extends StatefulWidget {
  const BottomNavigtionHome({super.key});

  @override
  State<BottomNavigtionHome> createState() => _BottomNavigtionHomeState();
}

class _BottomNavigtionHomeState extends State<BottomNavigtionHome> {
  bool _enableHero = true;

  final List<Map<String, dynamic>> getImageLink = [
    {
      "ImagesUrl": ImageUrl.imageBanners["image_url_second"],
      "tag": "tag1",
      "tittle": "Basic To Advanced Course",
    },
    {
      "ImagesUrl": ImageUrl.imageBanners["Image_url_first"],
      "tag": "tag2",
      "tittle": "Advanced Course",
    },
    {
      "ImagesUrl": ImageUrl.imageBanners["image_url_third"],
      "tag": "tag3",
      "tittle": "Situational Vocabulary course",
    },
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadFirebaseImages();

      DateTime.fromMillisecondsSinceEpoch.toString() ;
    });
  }

  Future<void> _loadFirebaseImages() async {
    ImageUrl.imageData = await FirebaseGetScannerLink().getScannerLink();

    if (!mounted) return;
    await precacheImage(
      NetworkImage(ImageUrl.imageData["payment_scanner"]),
      context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // 🔥 focus & gesture reset (scroll bug fix)
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.yellow,
          centerTitle: true,
          title: const Text("English With Chandan"),
        ),
        body: RepaintBoundary(
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            itemCount: getImageLink.length,
             separatorBuilder: (context , index) => SizedBox(height: 20,),
            itemBuilder: (context, index) {
              final item = getImageLink[index];
              return  Image.network(
                item["ImagesUrl"],
                width: double.infinity,
                fit: BoxFit.cover,
                frameBuilder: (context , child , frame , loaded){
                  if(frame == null){
                    return ShimmerBox();
                  }
                  return _courseCard(item, index) ;
                },
              );
            },
          ),
        ),
      ),
    );
  }

  // ---------------- UI WIDGETS ----------------

  Widget _courseCard(Map<String, dynamic> item, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item["tittle"],
          style: GoogleFonts.roboto(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        _courseImage(item, index),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () => _openDetails(item, index),
            icon: const Icon(Icons.arrow_forward),
            label: const Text(
              "More Details",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  Widget _courseImage(Map<String, dynamic> item, int index) {
    final image = ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        item["ImagesUrl"],
        width: double.infinity,
        fit: BoxFit.cover,

      ),
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _openDetails(item, index),
      child: _enableHero
          ? Hero(tag: item["tag"], child: image)
          : image,
    );
  }

  // ---------------- NAVIGATION ----------------

  Future<void> _openDetails(Map<String, dynamic> item, int index) async {
    setState(() => _enableHero = true);

    await Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 350),
        reverseTransitionDuration: Duration.zero, // 🔥 no back animation
        pageBuilder: (_, __, ___) => MoreDetails(
          index: index,
          tag: item["tag"],
          ImageUrl: item["ImagesUrl"],
        ),
      ),
    );

    if (mounted) {
      setState(() => _enableHero = false); // 🔥 disable Hero on back
    }
  }
}















// import 'package:english_with_chadan/profile_cubit/profile_cubit_data.dart';
// import 'package:english_with_chadan/profile_data.dart';
// import 'package:english_with_chadan/shimmer/shimmer_box.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'firebase_function/firebase_scanner_image.dart';
// import 'images_url.dart';
// import 'main_content/more_details.dart';
//
// class BottomNavigtionHome extends StatefulWidget {
//   const BottomNavigtionHome({super.key});
//
//   @override
//   State<BottomNavigtionHome> createState() => _BottomNavigtionHomeState();
// }
//
// class _BottomNavigtionHomeState extends State<BottomNavigtionHome> {
//   List<Map<String, dynamic>> getImageLink = [
//     {
//       "ImagesUrl": ImageUrl.imageBanners["image_url_second"],
//       "tag": "tag1",
//       "tittle": "Basic To Advanced Course",
//     },
//     {
//       "ImagesUrl": ImageUrl.imageBanners["Image_url_first"],
//       "tag": "tag2",
//       "tittle": "Advanced Course",
//     },
//     {
//       "ImagesUrl": ImageUrl.imageBanners["image_url_third"],
//       "tag": "tag3",
//       "tittle": "Situational Vocabulary course",
//     },
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       firebasegetImagesLink();
//     });
//   }
//
//   void firebasegetImagesLink() async {
//     ImageUrl.imageData = await FirebaseGetScannerLink().getScannerLink();
//
//     await precacheImage(
//       NetworkImage(ImageUrl.imageData["payment_scanner"]),
//       context,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//
//       appBar: AppBar(
//         leadingWidth: 70,
//         leading: Row(
//           children: [
//             SizedBox(width: 10),
//             InkWell(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => BlocProvider(
//                       create: (context) => ProfileCubitData(),
//                       child: ProfileData(),
//                     ),
//                   ),
//                 );
//               },
//               child: Image.asset(
//                 "aessets/images/icon_profile.png",
//                 width: 40,
//                 height: 40,
//               ),
//             ),
//           ],
//         ),
//         backgroundColor: Colors.yellow,
//         title: Text("English With Chandan"),
//         centerTitle: true,
//       ),
//       body: ListView.separated(
//
//         padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
//         separatorBuilder: (context, index) => SizedBox(height: 20),
//         itemBuilder: (context, index) {
//           return Image.network(
//             getImageLink[index]["ImagesUrl"],
//             width: double.infinity,
//             frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
//               if (frame == null) {
//                 // Loading state
//                 return SizedBox(height: 260, child: ShimmerBox());
//               }
//               // Loaded state
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Row rkh lete h
//                   SizedBox(height: 10),
//
//                   // step 2 ,
//                   Text(
//                     textScaler: TextScaler.linear(1.0),
//                     getImageLink[index]["tittle"],
//                     style: GoogleFonts.roboto(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//
//                   Material(
//                     child: InkWell(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => MoreDetails(
//                               index: index,
//                               tag: getImageLink[index]["tag"],
//                               ImageUrl: getImageLink[index]["ImagesUrl"],
//                             ),
//                           ),
//                         );
//                       },
//                       child: Stack(
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(20),
//                             child: Image.network(
//                               getImageLink[index]["ImagesUrl"],
//
//                               width: double.infinity,
//                             ),
//                           ),
//                           Hero(
//                             tag: getImageLink[index]["tag"],
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(20),
//                               child: Image.network(
//                                 getImageLink[index]["ImagesUrl"],
//                                 width: double.infinity,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 5),
//
//                   InkWell(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => MoreDetails(
//                             index: index,
//                             tag: getImageLink[index]["tag"],
//                             ImageUrl: getImageLink[index]["ImagesUrl"],
//                           ),
//                         ),
//                       );
//                     },
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         Text(
//                           textScaler: TextScaler.linear(1.0),
//                           "More Details  ",
//                           style: GoogleFonts.roboto(
//                             fontSize: 17,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.blue,
//                           ),
//                         ),
//                         Icon(Icons.arrow_forward, color: Colors.black),
//                       ],
//                     ),
//                   ),
//                 ],
//               );
//             },
//           );
//         },
//         itemCount: getImageLink.length,
//       ),
//     );
//   }
// }

 //