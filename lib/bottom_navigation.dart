import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'main_content/home_screen.dart';

class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController mAnimationController;
  late Animation<double> mAnimation;
  double startValue = 0;
  double endValue = 50;
  bool changeValue1 = true;
  bool changeValue2 = false;
  bool changeValue3 = false;
  int changeIndex = 0;

  List<Widget> bodyData = [

    HomeScreen(),

    SizedBox(
      child: Center(
        child: Text(
          "Coming soon",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
    ),

    SizedBox(
      width: double.infinity,
       height: double.infinity,

      child: Center(
        child: Text(
          "Coming soon",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();

    mAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    mAnimation = Tween<double>(begin: startValue, end: endValue).animate(
      CurvedAnimation(parent: mAnimationController, curve: Curves.easeInOut),
    );

    mAnimationController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    mAnimationController.dispose();
    super.dispose();
  }

  void trackIndex(int indexValue) {
    if (indexValue == 0) {
      changeValue1 = true;
      changeValue2 = false;
      changeValue3 = false;
      changeIndex = 0;
    } else if (indexValue == 1) {
      changeValue1 = false;
      changeValue2 = true;
      changeValue3 = false;
      changeIndex = 1;
    } else if (indexValue == 2) {
      changeValue1 = false;
      changeValue2 = false;
      changeValue3 = true;
      changeIndex = 2;
    }
    setState(() {});
  }

  void animateTo(double newValue, int index) {
    trackIndex(index);
    setState(() {
      startValue = mAnimation.value; // current position se start hoga
      endValue = newValue;
      mAnimation = Tween<double>(begin: startValue, end: endValue).animate(
        CurvedAnimation(parent: mAnimationController, curve: Curves.easeInOut),
      );
    });

    mAnimationController.forward(from: 0); // reset aur phir se start
  }

  @override
  Widget build(BuildContext context) {
    var dataHeight = MediaQuery.of(context).padding.top;
    var dataBottom = MediaQuery.of(context).padding.bottom;
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(height: dataHeight, color: Colors.yellow),
          ),
          Positioned(
            top: dataHeight,
            left: 0,
            right: 0,
            child: bodyData[changeIndex],
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Transform.translate(
              offset: Offset(-mAnimation.value, 0),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: SizedBox(
                  height: 70,
                  width: 300,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      changeValue1
                          ? _changeItem(Icons.home_outlined)
                          : _buildItem(Icons.home_outlined, "Course", 0, 0),
                      const SizedBox(width: 20),
                      changeValue2
                          ? _changeItem(Icons.library_books)
                          : _buildItem(
                              Icons.library_books,
                              "My Course",
                              100,
                              1,
                            ),
                      const SizedBox(width: 20),
                      changeValue3
                          ? _changeItem(Icons.settings)
                          : _buildItem(Icons.settings, "Settings", 150, 2),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItem(IconData icon, String title, double value, int trackIndex) {
    return InkWell(
      onTap: () => animateTo(value, trackIndex),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey.shade400,
            child: Icon(icon, color: Colors.white),
          ),
          Text(
            title,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _changeItem(IconData icon) {
    return Container(
      height: 70,
      width: 70,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            offset: (Offset(0, -1)),
            blurRadius: 1,
          ),
          BoxShadow(
            color: Colors.grey.shade300,
            offset: (Offset(-1, 0)),
            blurRadius: 1,
          ),
          BoxShadow(
            color: Colors.grey.shade300,
            offset: (Offset(1, 0)),
            blurRadius: 1,
          ),
          BoxShadow(
            color: Colors.grey.shade300,
            offset: (Offset(0, 1)),
            blurRadius: 1,
          ),
        ],
      ),

      child: Icon(icon, color: Colors.black, size: 30),
    );
  }
}

 