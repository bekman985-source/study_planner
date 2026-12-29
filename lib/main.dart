// phase 3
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
        scaffoldBackgroundColor: const Color(0xFF160D26),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9D4EDD),
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF241338),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        floatingActionButtonTheme:
            const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF9D4EDD),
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
  State<StudyPlannerScreen> createState() =>
      _StudyPlannerScreenState();
}

class _StudyPlannerScreenState extends State<StudyPlannerScreen> {

  // LOGIC: Store study goals.
  List<Map<String, dynamic>> goals = [
    {'subject': 'Flutter', 'hours': 3, 'done': false},
    {'subject': 'English', 'hours': 2, 'done': false},
    {'subject': 'Database', 'hours': 4, 'done': true},
  ];

  // LOGIC: Calculate total hours using fold().
  int get totalHours {
    return goals.fold<int>(
      0,
      (sum, goal) => sum + (goal['hours'] as int),
    );
  }

  // LOGIC: Count completed goals using where().
  int get completedGoals {
    return goals.where((goal) => goal['done'] == true).length;
  }

  // LOGIC: Calculate remaining goals.
  int get remainingGoals {
    return goals.where((goal) => goal['done'] == false).length;
  }

  // LOGIC: Add a sample goal.
  void addGoal() {
    setState(() {
      goals.add({
        'subject': 'Programming',
        'hours': 2,
        'done': false,
      });
    });
  }

  // LOGIC: Toggle goal status.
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
                color: Color(0xFFE0AAFF),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Keep learning and achieve your goals!',
              style: TextStyle(color: Colors.white60),
            ),
            const SizedBox(height: 20),

            // STATIC: Summary cards.
            Row(
              children: [
                Expanded(
                  child: SummaryCard(
                    title: 'Total Hours',
                    value: '$totalHours',
                    icon: Icons.access_time,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SummaryCard(
                    title: 'Completed',
                    value: '$completedGoals',
                    icon: Icons.check_circle_outline,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SummaryCard(
                    title: 'Remaining',
                    value: '$remainingGoals',
                    icon: Icons.pending_actions,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // CONNECTION: Display goals from the list.
            Expanded(
              child: goals.isEmpty
                  ? const Center(
                      child: Text(
                        'No study goals yet. Add your first goal!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white60,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: goals.length,
                      itemBuilder: (context, index) {
                        final goal = goals[index];
                        return Card(
                          color: const Color(0xFF2D1B42),
                          elevation: 3,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            onTap: () {
                              toggleGoal(index);
                            },
                            leading: Checkbox(
                              value: goal['done'],
                              activeColor: const Color(0xFF9D4EDD),
                              onChanged: (value) {
                                toggleGoal(index);
                              },
                            ),

                            title: Text(
                              goal['subject'],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                decoration: goal['done']
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                color: goal['done']
                                    ? Colors.white38
                                    : Colors.white,
                              ),
                            ),
                            subtitle: Text(
                              '${goal['hours']} study hours',
                              style: const TextStyle(
                                color: Color(0xFFC77DFF),
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.redAccent,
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

// STATIC: Reusable summary card widget.
class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF35204D),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 5,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: const Color(0xFFE0AAFF),
              size: 25,
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFFC77DFF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}