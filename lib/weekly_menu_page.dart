import 'package:flutter/material.dart';

class WeeklyMenuPage extends StatelessWidget {
  const WeeklyMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weekly Menu"),
        backgroundColor: const Color.fromARGB(255, 146, 121, 189),
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [

          dayCard("Monday", ["Rice", "Chicken", "Sambar", "Curd", "Banana"]),
          dayCard("Tuesday", ["Idly", "Chutney", "Vada", "Coffee", "Fruit"]),
          dayCard("Wednesday", ["Meals", "Fish", "Rasam", "Curd", "Sweet"]),
          dayCard("Thursday", ["Dosa", "Potato", "Chutney", "Tea", "Milk"]),
          dayCard("Friday", ["Biryani", "Chicken", "Salad", "Juice", "Ice Cream"]),

        ],
      ),
    );
  }

  Widget dayCard(String day, List<String> dishes) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              day,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            ...dishes.map((dish) => Text("🍽️ $dish")).toList(),

          ],
        ),
      ),
    );
  }
}