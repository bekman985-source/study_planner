import 'package:flutter/material.dart';

// STATIC: Entry point of the application
void main() {
  runApp(const MyStudyPlannerApp());
}

// STATIC: Root MaterialApp widget with purple theme
class MyStudyPlannerApp extends StatelessWidget {
  const MyStudyPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Study Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      home: const StaticStudyPlannerScreen(),
    );
  }
}

// STATIC: Main static screen layout without any logic or state
class StaticStudyPlannerScreen extends StatelessWidget {
  const StaticStudyPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: Top AppBar displaying the project title
      appBar: AppBar(
        title: const Text('My Study Planner'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),

      // STATIC: Body containing a heading and hard-coded goal cards
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // STATIC: Section heading above the list
            const Text(
              'Study Goals',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
            const SizedBox(height: 12),

            // STATIC: Hard-coded goal card 1
            const Card(
              elevation: 2,
              child: ListTile(
                leading: Icon(Icons.menu_book, color: Colors.purple),
                title: Text('Mobile App Development'),
                subtitle: Text('Planned hours: 4 hours'),
              ),
            ),
            const SizedBox(height: 8),

            // STATIC: Hard-coded goal card 2
            const Card(
              elevation: 2,
              child: ListTile(
                leading: Icon(Icons.menu_book, color: Colors.purple),
                title: Text('Database Administration'),
                subtitle: Text('Planned hours: 3 hours'),
              ),
            ),
            const SizedBox(height: 8),

            // STATIC: Hard-coded goal card 3
            const Card(
              elevation: 2,
              child: ListTile(
                leading: Icon(Icons.menu_book, color: Colors.purple),
                title: Text('Data Mining'),
                subtitle: Text('Planned hours: 2 hours'),
              ),
            ),
          ],
        ),
      ),

      // STATIC: FloatingActionButton with empty onPressed for Phase 1
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}