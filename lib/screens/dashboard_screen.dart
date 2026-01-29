import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../widgets/task_card.dart';
import '../models/task_model.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DateTime _selectedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    const goldAccent = Color(0xFFC19A6B);

    return Scaffold(
      // The background is now handled by the global theme (Deep Brown)
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("My Dashboard",
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1)),
            Text("Today, ${DateFormat('MMMM d, y').format(DateTime.now())}",
                style: const TextStyle(
                    color: Color.fromARGB(255, 240, 151, 42),
                    fontWeight: FontWeight.w500)),

            const SizedBox(height: 30),

            // Calendar Strip
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Calendar",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(
                    onPressed: () {},
                    child: const Text("View All >",
                        style: TextStyle(color: goldAccent))),
              ],
            ),

            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 14,
                itemBuilder: (context, index) {
                  DateTime day = DateTime.now().add(Duration(days: index));
                  bool isSelected = day.day == _selectedDay.day;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedDay = day),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 70,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color.fromARGB(255, 224, 152, 64)
                            : const Color(0xFF2C221E),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                    color:
                                        const Color.fromARGB(255, 232, 138, 23)
                                            .withOpacity(0.3),
                                    blurRadius: 10)
                              ]
                            : [],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(DateFormat('EEE').format(day),
                              style: TextStyle(
                                  color: isSelected
                                      ? Colors.black
                                      : Colors.white54)),
                          Text(day.day.toString(),
                              style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected
                                      ? Colors.black
                                      : Colors.white)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),
            const Text("Categories",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),

            // Categories Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 2.2,
              children: [
                _categoryBox("Family", Icons.people, Colors.orange),
                _categoryBox("School", Icons.school, Colors.green),
                _categoryBox("Personal", Icons.person, Colors.purple),
                _categoryBox("Work", Icons.work, Colors.blue),
              ],
            ),

            const SizedBox(height: 30),
            const Text("Today's Schedule",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),

            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('tasks')
                  .where('userId',
                      isEqualTo: FirebaseAuth.instance.currentUser?.uid)
                  .snapshots(),
              builder: (context, snapshot) {
                final tasks = snapshot.data?.docs.where((d) {
                      DateTime date = (d['dueDate'] as Timestamp).toDate();
                      return date.day == _selectedDay.day &&
                          d['isCompleted'] == false;
                    }).toList() ??
                    [];

                if (tasks.isEmpty) {
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                        color: const Color(0xFF2C221E),
                        borderRadius: BorderRadius.circular(20)),
                    child: const Center(
                        child: Text("Hooray! No tasks.",
                            style: TextStyle(
                                color: Colors.white38,
                                fontStyle: FontStyle.italic))),
                  );
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: tasks.length,
                  itemBuilder: (context, index) =>
                      TaskCard(task: TaskModel.fromFirestore(tasks[index])),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _categoryBox(String title, IconData icon, Color catColor) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2C221E), // Dark card
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: catColor, size: 28),
          const SizedBox(width: 12),
          Text(title,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 16)),
        ],
      ),
    );
  }
}
