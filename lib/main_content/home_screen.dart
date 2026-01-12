import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../bottom_navigtion_home.dart';
import '../no_notification_page.dart';
import 'help_page.dart';
import 'no_course_screen.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key, this.chnageIndex = 0});
    int chnageIndex;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Widget> bottomNavigationBodyData = [
    BottomNavigtionHome(),
    NoCourseScreen(),
    HelpPage(),
    NoNotificationPage(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      FocusScope.of(context).unfocus();
    });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: bottomNavigationBodyData[widget.chnageIndex],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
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

          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            child: GNav(
              tabBackgroundColor: Colors.yellow.shade400,
              activeColor: Colors.black,
              gap: 8,
              selectedIndex: widget.chnageIndex,
              onTabChange: (value) {
                widget.chnageIndex = value;
                setState(() {});
              },
              padding: EdgeInsets.all(16),

              tabs: [
                GButton(icon: Icons.home_outlined, text: "Home"),
                GButton(icon: Icons.library_books, text: "My Course"),
                GButton(icon: Icons.phone, text: "Help"),
                GButton(icon: Icons.notifications_active, text: "Notification"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

