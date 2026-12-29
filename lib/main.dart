// phase 5
import 'package:flutter/material.dart';
import 'database_helper.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // LOGIC: Initialize database
  await DatabaseHelper.instance.database;
  runApp(const MyApp());
}

// STATIC: Main application
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Study Planner',
      // STATIC: Dark Purple Theme
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9C6BFF),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF100B1D),
        cardColor: const Color(0xFF211832),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A112B),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

// LOGIC: Home Screen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {

  // LOGIC: Database instance
  final db = DatabaseHelper.instance;
  // LOGIC: Goals list
  List<Map<String, dynamic>> goals = [];
  bool isLoading = true;

  // LOGIC: Statistics getters
  int get totalHours {
    return goals.fold(
      0,
      (sum, goal) => sum + (goal['hours'] as int),
    );
  }
  int get completedGoals {
    return goals.where((goal) => goal['done'] == true).length;
  }
  int get remainingGoals {
    return goals.where((goal) => goal['done'] == false).length;
  }

  // LOGIC: Load saved goals
  @override
  void initState() {
    super.initState();
    loadGoals();
  }
  Future<void> loadGoals() async {
    final savedGoals = await db.getGoals();
    if (!mounted) return;
    setState(() {
      goals = savedGoals;
      isLoading = false;
    });
  }

  // LOGIC: Add goal
  Future<void> addGoal() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddGoalScreen(),
      ),
    );
    if (result == null) return;
    final id = await db.insertGoal(result);
    if (!mounted) return;
    setState(() {
      goals.add({
        ...result,
        'id': id,
      });
    });
  }

  // LOGIC: Toggle goal
  Future<void> toggleGoal(int index) async {
    final goal = goals[index];
    final newStatus = !(goal['done'] as bool);
    await db.updateGoal(goal['id'] as int, newStatus);
    if (!mounted) return;
    setState(() {
      goals[index]['done'] = newStatus;
    });
  }

  // LOGIC: Delete goal
  Future<void> deleteGoal(int index) async {
    final id = goals[index]['id'] as int;
    await db.deleteGoal(id);
    if (!mounted) return;
    setState(() {
      goals.removeAt(index);
    });
  }

  // STATIC: Home Screen UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Study Planner',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      // STATIC: Main Body
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Column(
              children: [

                // STATIC: Welcome Heading
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Your Study Overview',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                // STATIC: Statistics Cards
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          title: 'Total Hours',
                          value: '$totalHours',
                          icon: Icons.access_time,
                        ),
                      ),
                      Expanded(
                        child: StatCard(
                          title: 'Completed',
                          value: '$completedGoals',
                          icon: Icons.check_circle_outline,
                        ),
                      ),
                      Expanded(
                        child: StatCard(
                          title: 'Remaining',
                          value: '$remainingGoals',
                          icon: Icons.pending_actions,
                        ),
                      ),
                    ],
                  ),
                ),

                // STATIC: Goals Heading
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'My Study Goals',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                // STATIC: Goals List
                Expanded(
                  child: goals.isEmpty
                      ? const Center(
                          child: Text(
                            'No goals yet!\nStart adding your study goals.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: goals.length,
                          itemBuilder: (context, index) {
                            final goal = goals[index];

                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                              child: ListTile(
                                onTap: () => toggleGoal(index),

                                leading: Checkbox(
                                  value: goal['done'] as bool,
                                  activeColor: const Color(0xFFB388FF),
                                  onChanged: (_) => toggleGoal(index),
                                ),

                                title: Text(
                                  goal['subject'],
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    decoration:
                                        goal['done'] == true
                                            ? TextDecoration.lineThrough
                                            : TextDecoration.none,
                                  ),
                                ),

                                subtitle: Text(
                                  '${goal['hours']} Study Hours',
                                ),

                                trailing: IconButton(
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.redAccent,
                                  ),
                                  onPressed: () => deleteGoal(index),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),

      // STATIC: Floating Action Button
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF9C6BFF),
        foregroundColor: Colors.white,
        onPressed: addGoal,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// STATIC: Reusable Statistics Card
class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(5),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 5,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: const Color(0xFFB388FF),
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
            const SizedBox(height: 5),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

// LOGIC: Add Goal Screen
class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}

class _AddGoalScreenState extends State<AddGoalScreen> {

  // LOGIC: Text Controllers
  final subjectController = TextEditingController();
  final hoursController = TextEditingController();

  String? errorMessage;

  // LOGIC: Validation and Save
  void saveGoal() {
    final subject = subjectController.text.trim();
    final hours = int.tryParse(hoursController.text.trim());

    if (subject.isEmpty || hours == null || hours <= 0) {
      setState(() {
        errorMessage =
            'Enter a subject and valid hours greater than 0.';
      });
      return;
    }

    Navigator.pop(context, {
      'subject': subject,
      'hours': hours,
      'done': false,
    });
  }

  // LOGIC: Dispose Controllers
  @override
  void dispose() {
    subjectController.dispose();
    hoursController.dispose();
    super.dispose();
  }

  // STATIC: Add Goal UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Goal'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            // STATIC: Subject TextField
            TextField(
              controller: subjectController,
              decoration: const InputDecoration(
                labelText: 'Subject Name',
                prefixIcon: Icon(Icons.book),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // STATIC: Hours TextField
            TextField(
              controller: hoursController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Study Hours',
                prefixIcon: Icon(Icons.access_time),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // STATIC: Error Message
            if (errorMessage != null)
              Text(
                errorMessage!,
                style: const TextStyle(
                  color: Colors.redAccent,
                ),
              ),

            const SizedBox(height: 20),

            // STATIC: Save Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: saveGoal,
                icon: const Icon(Icons.save),
                label: const Text('Save Goal'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9C6BFF),
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}