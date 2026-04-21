import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('App Info'),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            ListTile(
              leading: Icon(Icons.app_registration, color: Colors.blue),
              title: Text('App Name'),
              subtitle: Text('Student Courses App'),
              trailing: Text('v1.0', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 5),
            ListTile(
              leading: Icon(Icons.person, color: Colors.blue),
              title: Text('Developer'),
              subtitle: Text('Mobile App Student'),
              trailing: Icon(Icons.star, color: Colors.amber),
            ),
            SizedBox(height: 5),
            ListTile(
              leading: Icon(Icons.school, color: Colors.blue),
              title: Text('Purpose'),
              subtitle: Text('Course Mini Project'),
              trailing: Icon(Icons.check_circle, color: Colors.green),
            ),
            SizedBox(height: 5),
            ListTile(
              leading: Icon(Icons.build, color: Colors.blue),
              title: Text('Built With'),
              subtitle: Text('Flutter & Dart'),
              trailing: Icon(Icons.flutter_dash, color: Colors.blue),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
