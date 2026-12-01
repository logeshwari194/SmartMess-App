import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/student.png"),
            ),

            const SizedBox(height: 20),

            profileItem("Name", "Logeshwari"),
            profileItem("Age", "20"),
            profileItem("Parent Name", "sekar.L & Rajammal.S"),

          ],
        ),
      ),
    );
  }

  Widget profileItem(String title, String value) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}