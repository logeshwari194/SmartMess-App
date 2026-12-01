import 'package:flutter/material.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard>
    with SingleTickerProviderStateMixin {
  bool attendanceMarked = false;

  late AnimationController animationController;
  late Animation<double> fadeAnimation;

  @override
  void initState() {
    super.initState();

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    fadeAnimation = CurvedAnimation(
      parent: animationController,
      curve: Curves.easeInOut,
    );

    animationController.forward();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  void markAttendance() {
    setState(() {
      attendanceMarked = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("✅ Attendance marked successfully!"),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF6F6),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF087F8C),
        foregroundColor: Colors.white,

        title: const Text(
          "SmartMess",
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("🔔 No new notifications"),
                ),
              );
            },
            icon: const Icon(Icons.notifications_none),
          ),

          IconButton(
            onPressed: () {
              _showLogoutDialog();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: FadeTransition(
        opacity: fadeAnimation,

        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // =========================
              // WELCOME CARD
              // =========================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF087F8C),
                      Color(0xFF00A6A6),
                    ],
                  ),

                  borderRadius: BorderRadius.circular(25),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.teal.withOpacity(0.25),
                      blurRadius: 15,
                      offset: const Offset(0, 7),
                    ),
                  ],
                ),

                child: Row(
                  children: [

                    Container(
                      height: 65,
                      width: 65,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.person,
                        size: 40,
                        color: Color(0xFF087F8C),
                      ),
                    ),

                    const SizedBox(width: 16),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          Text(
                            "Welcome Student 👋",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 6),

                          Text(
                            "Have a great day!",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),

                        ],
                      ),
                    ),

                    const Icon(
                      Icons.restaurant,
                      color: Colors.white,
                      size: 38,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // =========================
              // QUICK STATISTICS
              // =========================

              const Text(
                "Quick Overview",
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [

                  Expanded(
                    child: _statCard(
                      Icons.check_circle,
                      "Present",
                      "10 Days",
                      Colors.green,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _statCard(
                      Icons.calendar_month,
                      "Attendance",
                      "83%",
                      Colors.blue,
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [

                  Expanded(
                    child: _statCard(
                      Icons.restaurant_menu,
                      "Meals",
                      "30",
                      Colors.orange,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _statCard(
                      Icons.account_balance_wallet,
                      "Fee Status",
                      "Paid",
                      Colors.purple,
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 25),

              // =========================
              // TODAY'S MENU
              // =========================

              const Text(
                "Today's Menu 🍽️",
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              _menuCard(
                Icons.free_breakfast,
                "Breakfast",
                "Idli • Sambar • Chutney",
                "7:30 AM - 9:00 AM",
              ),

              const SizedBox(height: 10),

              _menuCard(
                Icons.lunch_dining,
                "Lunch",
                "Rice • Meals • Vegetable Curry",
                "12:30 PM - 2:00 PM",
              ),

              const SizedBox(height: 10),

              _menuCard(
                Icons.dinner_dining,
                "Dinner",
                "Chapati • Kurma • Salad",
                "7:30 PM - 9:00 PM",
              ),

              const SizedBox(height: 25),

              // =========================
              // ATTENDANCE
              // =========================

              const Text(
                "Today's Attendance",
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Column(
                  children: [

                    Row(
                      children: [

                        Container(
                          padding: const EdgeInsets.all(14),

                          decoration: BoxDecoration(
                            color: Colors.teal.withOpacity(0.12),
                            shape: BoxShape.circle,
                          ),

                          child: const Icon(
                            Icons.how_to_reg,
                            color: Color(0xFF087F8C),
                            size: 32,
                          ),
                        ),

                        const SizedBox(width: 15),

                        const Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,

                            children: [

                              Text(
                                "Meal Attendance",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                ),
                              ),

                              SizedBox(height: 5),

                              Text(
                                "Mark attendance for today's meals",
                                style: TextStyle(
                                  color: Colors.grey,
                                ),
                              ),

                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,
                      height: 52,

                      child: ElevatedButton.icon(
                        onPressed: attendanceMarked
                            ? null
                            : markAttendance,

                        icon: Icon(
                          attendanceMarked
                              ? Icons.check_circle
                              : Icons.check,
                        ),

                        label: Text(
                          attendanceMarked
                              ? "Attendance Marked"
                              : "Mark Attendance",

                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF087F8C),

                          foregroundColor: Colors.white,

                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // =========================
              // ATTENDANCE PROGRESS
              // =========================

              const Text(
                "Attendance Progress 📊",
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Row(
                  children: [

                    SizedBox(
                      height: 90,
                      width: 90,

                      child: Stack(
                        alignment: Alignment.center,

                        children: [

                          CircularProgressIndicator(
                            value: 0.83,
                            strokeWidth: 9,

                            backgroundColor:
                                Colors.grey.shade200,

                            color: const Color(0xFF087F8C),
                          ),

                          const Text(
                            "83%",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 22),

                    const Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(
                          "Good Attendance 👍",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 8),

                        Text(
                          "Present : 10 days",
                          style: TextStyle(
                            color: Colors.green,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          "Absent : 2 days",
                          style: TextStyle(
                            color: Colors.red,
                          ),
                        ),

                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // =========================
              // EXTRA FEATURES
              // =========================

              const Text(
                "Quick Actions",
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [

                  Expanded(
                    child: _actionButton(
                      Icons.history,
                      "History",
                      () {
                        _showMessage(
                          "Attendance history will appear here",
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _actionButton(
                      Icons.feedback_outlined,
                      "Feedback",
                      () {
                        _showFeedbackDialog();
                      },
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [

                  Expanded(
                    child: _actionButton(
                      Icons.notifications_active_outlined,
                      "Alerts",
                      () {
                        _showMessage(
                          "No new alerts",
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _actionButton(
                      Icons.person_outline,
                      "Profile",
                      () {
                        _showMessage(
                          "Student profile",
                        );
                      },
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 30),

              // =========================
              // FOOTER
              // =========================

              Center(
                child: Text(
                  "SmartMess • Eat Smart • Save Food 🌱",
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // =========================
  // STAT CARD
  // =========================

  Widget _statCard(
    IconData icon,
    String title,
    String value,
    Color iconColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        children: [

          Icon(
            icon,
            color: iconColor,
            size: 30,
          ),

          const SizedBox(height: 8),

          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            value,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // MENU CARD
  // =========================

  Widget _menuCard(
    IconData icon,
    String title,
    String food,
    String time,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Row(
        children: [

          Container(
            padding: const EdgeInsets.all(13),

            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.10),
              borderRadius: BorderRadius.circular(14),
            ),

            child: Icon(
              icon,
              color: const Color(0xFF087F8C),
              size: 30,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  food,
                  style: const TextStyle(
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  time,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // ACTION BUTTON
  // =========================

  Widget _actionButton(
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,

      borderRadius: BorderRadius.circular(18),

      child: Container(
        height: 90,

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            Icon(
              icon,
              color: const Color(0xFF087F8C),
              size: 30,
            ),

            const SizedBox(height: 8),

            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================
  // MESSAGE
  // =========================

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // =========================
  // FEEDBACK
  // =========================

  void _showFeedbackDialog() {
    final controller = TextEditingController();

    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text("Send Feedback"),

          content: TextField(
            controller: controller,

            maxLines: 4,

            decoration: InputDecoration(
              hintText: "Enter your feedback...",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                _showMessage(
                  "Feedback submitted successfully!",
                );
              },
              child: const Text("Submit"),
            ),
          ],
        );
      },
    );
  }

  // =========================
  // LOGOUT
  // =========================

  void _showLogoutDialog() {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text("Logout"),

          content: const Text(
            "Are you sure you want to logout?",
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                _showMessage(
                  "Logged out successfully",
                );
              },
              child: const Text("Logout"),
            ),
          ],
        );
      },
    );
  }
}