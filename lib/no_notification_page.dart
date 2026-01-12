import 'package:flutter/material.dart';

class NoNotificationPage extends StatelessWidget {
  const NoNotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leadingWidth: double.infinity,
        leading: Row(
          children: [
            SizedBox(width: 10),
            Icon(Icons.arrow_back),
            SizedBox(width: 10),
            Text(
              "Notification",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),

        toolbarHeight: 60,

        backgroundColor: Colors.grey.shade300,
      ),

      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey.shade300,
              radius: 50,
              child: Icon(
                Icons.notification_important,
                color: Colors.black,
                size: 50,
              ),
            ),
            const SizedBox(height: 10,),
            Text("There is nothing here" ,style: TextStyle(color: Colors.black,fontSize: 20 ,fontWeight: FontWeight.bold),),
          ],
        ),
      ),
    );
  }
}

