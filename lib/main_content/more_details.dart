import 'package:english_with_chadan/reveunce_cat_screen.dart';
import 'package:flutter/material.dart';

import '../images_url.dart';

class MoreDetails extends StatefulWidget {
  final String tag;
  final bool dataChnage;
  final bool dataChnage2;
  final String ImageUrl;
  final int index;
  MoreDetails({
    super.key,
    required this.tag,
    this.dataChnage = false,
    this.dataChnage2 = false,
    required this.ImageUrl,
    required this.index,
  });

  @override
  State<MoreDetails> createState() => _MoreDetailsState();
}

class _MoreDetailsState extends State<MoreDetails> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        firebasegetImagesLink();
      }
    });
  }

  // @override
  // void dispose() {
  //   FocusScope.of(context).unfocus();
  //   super.dispose();
  // }

  void firebasegetImagesLink() {
    precacheImage(NetworkImage(ImageUrl.imageData["payment_scanner"]), context);
  }

  List<Map<String, dynamic>> fullMoreDetailsData = [
    {
      "tittle": "Basic To Advance",
      "Topics": [
        "State of Being",
        "State of Possession",
        "Tenses (Present, Past, Future – all aspects)",
        "Passive Voice",
        "Modal Verbs (can, could, may, must, should, etc.)",
        "Conditional Sentences (0, 1st, 2nd, 3rd)",
        "Causative Sentences (have/get something done)",
        "Infinitives",
        "Participles (present, past, perfect)",
        "Gerunds",
        "Clauses (noun, adjective, adverb)",
        "Prepositions (place, time, movement, advanced)",
        "Advanced Structures (inversions, cleft sentences)",
      ],
      "CoursePrice": "2000.00",
      "offerings": 'lifetime',
    },

    {
      "tittle": "Advance course",
      "Topics": [
        "Modal Verbs (can, could, may, must, should, etc.)",
        "Conditional Sentences (0, 1st, 2nd, 3rd)",
        "Causative Sentences (have/get something done)",
        "Infinitives",
        "Participles (present, past, perfect)",
        "Gerunds",
        "Clauses (noun, adjective, adverb)",
        "Prepositions (place, time, movement, advanced)",
        "Advanced Structures (inversions, cleft sentences)",
      ],
      "CoursePrice": "1500.00",
      "offerings": 'lifetimeadvance',
    },
    {
      "tittle": "Situational Vocabulary course",
      "Topics": [
        "Daily Life",
        "Cooking",
        "Romantic",
        "Celebration",
        "Wedding",
        "Death",
        "Accident",
        "Hospital",
        "Crime & Investigation",
        "Pregnancy",
        "Courtroom",
        "Fire",
        "Earthquake",
        "Landslide",
        "Flood",
        "Construction",
        "Travelling",
        "Shopping",
        "Politics",
        "Swimming",
        "Cricket",
        "Office / Work Life",
        "School / Education",
        "Village Life",
        "Business",
        "Bank",
        "High-Level Verbs (Power Verbs)",
        "High-Level Adjectives",
        "High-Level Adverbs",
        "Useful Idioms & Phares",
        "Advanced Speaking Connectors",
        "Academic & Professional Vocabulary",
      ],
      "CoursePrice": "1000.00",
      "offerings": 'lifetime_vocuab',
    },
  ];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 5,

        backgroundColor: Colors.white,
        bottom: PreferredSize(
          preferredSize: Size(double.infinity, 60),
          child: AppBar(
            backgroundColor: Colors.white,
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back),
            ),
            title: Text(
              fullMoreDetailsData[widget.index]["tittle"],
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        top: false,
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Hero(
                      flightShuttleBuilder:
                          (context, anim, direction, fromContext, toContext) {
                            final Widget toHero = toContext.widget;
                            if (direction == HeroFlightDirection.pop) {
                              return FadeTransition(
                                opacity: AlwaysStoppedAnimation(0),
                                child: toHero,
                              );
                            } else {
                              return toHero;
                            }
                          },
                      tag: widget.tag,

                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Image.network(
                              widget.ImageUrl,
                              width: double.infinity,
                            ),
                            Icon(
                              Icons.play_circle,
                              color: Colors.white,
                              size: 90,
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    Text(
                      "Course includes",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),

                    Text(
                      "Class Access : 1 year",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Class Type : Recorded Classes",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 20),

                    Text(
                      "Requirement",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "1. No Degree Required.",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "2. Access Only Our Mobile App.",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 20),
                    Text(
                      "Course Syllabus",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    ListView.separated(
                      separatorBuilder: (_, juniorIndex) =>
                          SizedBox(height: 10),
                      itemCount:
                          fullMoreDetailsData[widget.index]["Topics"].length,

                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, i) {
                        return Container(
                          height: 50,
                          width: (width - 60) / 2,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.shade400),
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              "   ${fullMoreDetailsData[widget.index]["Topics"][i]}",

                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 90),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                height: 80,
                width: double.infinity,

                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(1, 0),
                      color: Colors.grey,
                      blurRadius: 3,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    SizedBox(width: 20),
                    Text(
                      "₹${fullMoreDetailsData[widget.index]["CoursePrice"]}",

                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 30),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          openModelBottomSheet(
                            ImageData:     widget.ImageUrl,
                            offerings:
                                fullMoreDetailsData[widget.index]["offerings"],
                            context: context,
                            tittle: fullMoreDetailsData[widget.index]["tittle"],
                            price:
                                fullMoreDetailsData[widget
                                    .index]["CoursePrice"],
                          );
                        },

                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (context) => ScannerPage(
                        //       paymentPage: fullMoreDetailsData[widget.index]["CoursePrice"],
                        //     ),
                        //   ),
                        // );
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.yellow.shade400,
                          foregroundColor: Colors.black,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        child: Text("Buy Now", style: TextStyle(fontSize: 18)),
                      ),
                    ),
                    SizedBox(width: 20),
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

