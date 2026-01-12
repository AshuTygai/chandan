import 'package:flutter/material.dart';

import 'bottom_navigtion_home.dart';
import 'main_content/no_course_screen.dart';

class TabBarScreen extends StatelessWidget {
  const TabBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        drawer: Drawer(),
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(
            "English With Chandan",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(50),

            child: Column(
              children: [
                Container(
                  height: 45,

                  decoration: BoxDecoration(
                    color: Colors.green.shade200,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  child: TabBar(
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerColor: Colors.transparent,
                    unselectedLabelColor: Colors.black,
                    labelColor: Colors.white,
                    unselectedLabelStyle: TextStyle(fontSize: 16),
                    labelStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    indicator: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
           tabs: [Text("Course"), Text("My Course"), Text("Help")],
                  ),
                ),
                SizedBox(height: 5),
              ],
            ),
          ),
        ),

        body: TabBarView(
          children: [BottomNavigtionHome(), NoCourseScreen(), NoCourseScreen()],
        ),
      ),
    );
  }
}


