// phase 2
import 'package:flutter/material.dart';

void main() {
  runApp(const MyStudyPlanner());
}

class MyStudyPlanner extends StatelessWidget {
  const MyStudyPlanner({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Study Planner',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color.fromARGB(255, 22, 13, 38),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 123, 44, 191),
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 36, 19, 56),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color.fromARGB(255, 157, 78, 221),
          foregroundColor: Colors.white,
        ),
      ),
      home: const StudyPlannerScreen(),
    );
  }
}

class StudyPlannerScreen extends StatefulWidget {
  const StudyPlannerScreen({super.key});

  @override
  State<StudyPlannerScreen> createState() => _StudyPlannerScreenState();
}

class _StudyPlannerScreenState extends State<StudyPlannerScreen> {
  // LOGIC: Store study goals in a list of maps.

  List<Map<String, dynamic>> goals = [
    {'subject': 'Flutter', 'hours': 3, 'done': false},
    {'subject': 'English', 'hours': 2, 'done': false},
    {'subject': 'Database', 'hours': 4, 'done': true},
  ];

  // LOGIC: Add a sample goal.
  void addGoal() {
    setState(() {
      goals.add({'subject': 'Programming', 'hours': 2, 'done': false});
    });
  }

  // LOGIC: Toggle goal completion.
  void toggleGoal(int index) {
    setState(() {
      goals[index]['done'] = !goals[index]['done'];
    });
  }

  // LOGIC: Delete a goal.
  void deleteGoal(int index) {
    setState(() {
      goals.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Study Planner',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Study Goals',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 218, 168, 248),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Keep learning and achieve your goals',
              style: TextStyle(
                color: Color.fromARGB(153, 255, 255, 255),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: goals.isEmpty
                  ? const Center(
                      child: Text(
                        'No study goals yet. Add your first goal!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color.fromARGB(153, 249, 246, 246),
                          fontSize: 16,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: goals.length,
                      itemBuilder: (context, index) {
                        final goal = goals[index];
                        return Card(
                          color: const Color.fromARGB(255, 45, 27, 66),
                          elevation: 3,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            // CONNECTION: Connect tile tap to toggle function.
                            onTap: () {
                              toggleGoal(index);
                            },
                            leading: Checkbox(
                              value: goal['done'],

                              // CONNECTION: Connect checkbox to toggle function.
                              onChanged: (value) {
                                toggleGoal(index);
                              },
                              activeColor: const Color.fromARGB(
                                255,
                                157,
                                78,
                                221,
                              ),
                            ),
                            title: Text(
                              goal['subject'],
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                decoration: goal['done']
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                color: goal['done']
                                    ? const Color.fromARGB(97, 255, 255, 255)
                                    : const Color.fromARGB(255, 249, 246, 246),
                              ),
                            ),
                            subtitle: Text(
                              '${goal['hours']} study hours',
                              style: const TextStyle(
                                color: Color.fromARGB(255, 199, 125, 255),
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Color.fromARGB(255, 255, 82, 82),
                              ),
                              onPressed: () {
                                deleteGoal(index);
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addGoal,
        child: const Icon(Icons.add),
      ),
    );
  }
}



