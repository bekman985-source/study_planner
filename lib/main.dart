// phase 4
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

  // LOGIC: Calculate total hours.
  int get totalHours {
    return goals.fold<int>(
      0,
      (sum, goal) => sum + (goal['hours'] as int),
    );
  }

  // LOGIC: Count completed goals.
  int get completedGoals {
    return goals.where((goal) => goal['done'] == true).length;
  }

  // LOGIC: Count remaining goals.
  int get remainingGoals {
    return goals.where((goal) => goal['done'] == false).length;
  }

  // LOGIC: Add goal using the second screen.
  Future<void> addGoal() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddGoalScreen(),
      ),
    );
    if (result != null) {
      setState(() {
        goals.add(result);
      });
    }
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

// STATIC: Reusable summary card.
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

// LOGIC: Second screen for adding a goal.
class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}
class _AddGoalScreenState extends State<AddGoalScreen> {

  // LOGIC: Text controllers.

  final TextEditingController subjectController =
      TextEditingController();
  final TextEditingController hoursController =
      TextEditingController();

  // LOGIC: Form validation and save.

  void saveGoal() {
    final subject = subjectController.text.trim();
    final hours = int.tryParse(hoursController.text.trim());
    if (subject.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a subject name'),
        ),
      );
      return;
    }
    if (hours == null || hours <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Hours must be a number greater than 0'),
        ),
      );
      return;
    }
    Navigator.pop(context, {
      'subject': subject,
      'hours': hours,
      'done': false,
    });
  }

  // LOGIC: Dispose controllers.

  @override
  void dispose() {
    subjectController.dispose();
    hoursController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Goal'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Create a Study Goal',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFFE0AAFF),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Subject Name',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: subjectController,
              decoration: InputDecoration(
                hintText: 'Enter subject name',
                prefixIcon: const Icon(Icons.book),
                filled: true,
                fillColor: const Color(0xFF2D1B42),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Study Hours',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: hoursController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter study hours',
                prefixIcon: const Icon(Icons.access_time),
                filled: true,
                fillColor: const Color(0xFF2D1B42),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: saveGoal,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9D4EDD),
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'Save Goal',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}