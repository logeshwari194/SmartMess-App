import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        children: [

          Card(
            child: ListTile(
              leading: Image.asset("assets/food.png", width: 40, height: 40,fit: BoxFit.cover),
              title: const Text("Special Lunch Today"),
              subtitle: const Text("Chicken Biriyani 🍗"),
            ),
          ),

          Card(
            child: ListTile(
              leading: Image.asset("assets/notice.png", width: 40, height: 40,fit: BoxFit.cover),
              title: const Text("Mess Closed Tomorrow"),
            ),
          ),

          Card(
            child: ListTile(
              leading: Image.asset("assets/notification.png", width: 40,height: 40,fit: BoxFit.cover),
              title: const Text("New Menu Added"),
            ),
          ),
        ],
      ),
    );
  }
}