import 'package:flutter/material.dart';
import 'package:smartmess_app/student%20dashboard.dart';

import 'AdminDashboard.dart';
import 'Kitchen Dashboard.dart';

void main() {
  runApp(const SmartMessApp());
}

class SmartMessApp extends StatelessWidget {
  const SmartMessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String role = "Student";

  String getImage() {
    switch (role) {
      case "Admin":
        return "assets/admin.png";
      case "Kitchen":
        return "assets/kitchen.png";
      default:
        return "assets/student.png";
    }
  }

  Color getButtonColor() {
    switch (role) {
      case "Admin":
        return const Color.fromARGB(255, 198, 92, 15);
      case "Kitchen":
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple, Colors.pink],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Container(
            width: 800,
            height: 450,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [

                // LEFT SIDE
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        const Text(
                          "SmartMess App",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        TextField(
                          decoration: InputDecoration(
                            hintText: "Username",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        TextField(
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: "Password",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // ROLE SELECT BUTTONS
                            DropdownButtonFormField(
                         value: role,
                         items: ["Student", "Admin", "Kitchen"]
                              .map((r) => DropdownMenuItem(
                          value: r,
                          child: Text(r),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    role = value.toString();
                  });
                },
                decoration: InputDecoration(
                  labelText: "Select Role",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 20),
                        // LOGIN BUTTON
                        ElevatedButton(
                          onPressed: () {
                            if (role == "Admin") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>  AdminDashboard()),
                              );
                            } else if (role == "Student") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => StudentDashboard()),
                              );
                            } else if (role == "Kitchen") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => KitchenDashboard()),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: getButtonColor(),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 50, vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            "Login",
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // RIGHT SIDE IMAGE
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    child: ClipRRect(
                      key: ValueKey(role),
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        getImage(),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ROLE CHIP
  Widget roleChip(String text) {
    return GestureDetector(
      onTap: () {
        setState(() {
          role = text;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: role == text ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.black),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: role == text ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}


