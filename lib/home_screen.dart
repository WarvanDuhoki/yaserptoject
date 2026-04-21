import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Student Courses'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView(
          children: [
            // Horizontal ListView (Lecture 02 - scrollDirection)
            Container(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  categoryBox('Year 1'),
                  SizedBox(width: 8),
                  categoryBox('Year 2'),
                  SizedBox(width: 8),
                  categoryBox('Year 3'),
                  SizedBox(width: 8),
                  categoryBox('Year 4'),
                  SizedBox(width: 8),
                  categoryBox('Electives'),
                ],
              ),
            ),
            SizedBox(height: 10),

            // Vertical ListView items using ListTile (Lecture 03)
            courseCard('Mathematics', 'Calculus and Algebra', '3 Credits', Icons.calculate),
            SizedBox(height: 5),
            courseCard('Physics', 'Mechanics and Waves', '3 Credits', Icons.science),
            SizedBox(height: 5),
            courseCard('English', 'Writing and Grammar', '2 Credits', Icons.book),
            SizedBox(height: 5),
            courseCard('History', 'World Civilizations', '2 Credits', Icons.history_edu),
            SizedBox(height: 5),
            courseCard('Computer Science', 'Programming Basics', '4 Credits', Icons.computer),
            SizedBox(height: 5),
            courseCard('Chemistry', 'Organic Chemistry', '3 Credits', Icons.biotech),
            SizedBox(height: 20),

            // Button to navigate to second screen (Lecture 04)
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/detail');
              },
              child: Text('View App Info'),
            ),
          ],
        ),
      ),
    );
  }
}

Widget categoryBox(String label) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 20),
    decoration: BoxDecoration(
      color: Colors.blue,
      borderRadius: BorderRadius.circular(25),
    ),
    child: Center(
      child: Text(
        label,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    ),
  );
}

Widget courseCard(String title, String subtitle, String credits, IconData icon) {
  return Container(
    color: Colors.blueGrey,
    child: ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(
        title,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.white70),
      ),
      trailing: Image.asset('assets/nawroz.png', width: 80, height: 80),
    ),
  );
}
