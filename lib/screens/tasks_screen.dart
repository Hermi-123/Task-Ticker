import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task_model.dart';
import '../widgets/task_card.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});
  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  String selectedCategory = "All Categories";

  // Luxury Colors
  static const Color darkBg = Color(0xFF1B1412);
  static const Color cardColor = Color(0xFF2C221E);
  static const Color goldAccent = Color(0xFFC19A6B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg, // ዳራውን ወደ ጥቁር ቡኒ ቀየርነው
      body: Column(
        children: [
          // 1. Category Dropdown Section
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Filter by Category",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: goldAccent // የወርቅ ከለር
                      ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: cardColor, // የሳጥኑ ውስጥ ከለር
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: goldAccent.withOpacity(0.3)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedCategory,
                      isExpanded: true,
                      dropdownColor: cardColor, // የምርጫ ዝርዝሩ ዳራ
                      icon: const Icon(Icons.keyboard_arrow_down,
                          color: goldAccent),
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                      items: [
                        "All Categories",
                        "Work",
                        "Personal",
                        "School",
                        "Family"
                      ]
                          .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(e,
                                  style: const TextStyle(color: Colors.white))))
                          .toList(),
                      onChanged: (val) =>
                          setState(() => selectedCategory = val!),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 2. Action Buttons (Customize & Calendar)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: [
                Expanded(
                  child: _buildOutlinedButton(
                      Icons.add_circle_outline, "Customize", () {}),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildOutlinedButton(
                      Icons.calendar_month_outlined, "Calendar", () {}),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          // 3. Task List Section
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('tasks')
                  .where('userId',
                      isEqualTo: FirebaseAuth.instance.currentUser?.uid)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                      child: CircularProgressIndicator(color: goldAccent));
                }

                final docs = snapshot.data?.docs ?? [];
                final tasks = docs
                    .map((doc) => TaskModel.fromFirestore(doc))
                    .where((t) =>
                        (selectedCategory == "All Categories" ||
                            t.categoryId == selectedCategory) &&
                        !t.isCompleted)
                    .toList();

                if (tasks.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.assignment_late_outlined,
                            size: 80, color: Colors.white.withOpacity(0.1)),
                        const SizedBox(height: 15),
                        Text(
                          "No tasks in $selectedCategory",
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.3),
                              fontSize: 16),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  physics: const BouncingScrollPhysics(),
                  itemCount: tasks.length,
                  itemBuilder: (context, index) => TaskCard(task: tasks[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Helper Widget for Buttons
  Widget _buildOutlinedButton(IconData icon, String label, VoidCallback onTap) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18, color: goldAccent),
      label: Text(label,
          style: const TextStyle(color: Colors.white, fontSize: 13)),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
        side: BorderSide(color: goldAccent.withOpacity(0.5)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: cardColor,
      ),
    );
  }
}
