import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task_model.dart';
import '../widgets/task_card.dart';

class CalendarViewScreen extends StatefulWidget {
  const CalendarViewScreen({super.key});

  @override
  State<CalendarViewScreen> createState() => _CalendarViewScreenState();
}

class _CalendarViewScreenState extends State<CalendarViewScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  List<DateTime> _getDaysInMonth(DateTime month) {
    final first = DateTime(month.year, month.month, 1);
    final daysBefore = first.weekday % 7;
    final start = first.subtract(Duration(days: daysBefore));
    return List.generate(42, (i) => start.add(Duration(days: i)));
  }

  bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  Widget build(BuildContext context) {
    final days = _getDaysInMonth(_focusedDay);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Full Calendar", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF4A90E2),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('tasks')
            .where('userId', isEqualTo: FirebaseAuth.instance.currentUser?.uid)
            .snapshots(),
        builder: (context, snapshot) {
          final allTasks = snapshot.data?.docs
              .map((doc) => TaskModel.fromFirestore(doc))
              .toList() ?? [];

          return Column(
            children: [
              // 1. Month Navigation Header
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF4A90E2),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left, color: Colors.white),
                      onPressed: () => setState(() => _focusedDay = DateTime(_focusedDay.year, _focusedDay.month - 1)),
                    ),
                    Text(
                      DateFormat('MMMM yyyy').format(_focusedDay).toUpperCase(),
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1),
                    ),
                    IconButton(
                      icon: const Icon(Icons.chevron_right, color: Colors.white),
                      onPressed: () => setState(() => _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + 1)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 2. Weekday Headers
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
                      .map((d) => Text(d, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold))).toList(),
                ),
              ),

              const SizedBox(height: 10),

              // 3. Calendar Grid
              GridView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7),
                itemCount: 42,
                itemBuilder: (context, index) {
                  final day = days[index];
                  bool isSelected = isSameDay(day, _selectedDay);
                  bool isCurrentMonth = day.month == _focusedDay.month;
                  
                  // Logic to show a blue dot if a day has tasks
                  bool hasTasks = allTasks.any((t) => isSameDay(t.dueDate, day) && !t.isCompleted);

                  return GestureDetector(
                    onTap: () => setState(() => _selectedDay = day),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFF4A90E2) : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "${day.day}",
                            style: TextStyle(
                              color: isSelected ? Colors.white : (isCurrentMonth ? Colors.black : Colors.grey.shade300),
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              fontSize: 16
                            ),
                          ),
                          if (hasTasks && !isSelected)
                            Container(
                              margin: const EdgeInsets.only(top: 4),
                              width: 5,
                              height: 5,
                              decoration: const BoxDecoration(color: Color(0xFF4A90E2), shape: BoxShape.circle),
                            )
                        ],
                      ),
                    ),
                  );
                },
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 25),
                child: Divider(height: 40),
              ),

              // 4. Tasks for the tapped day
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    Text(
                      isSameDay(_selectedDay, DateTime.now()) 
                        ? "Today's Schedule" 
                        : "Schedule for ${DateFormat('MMM d').format(_selectedDay)}",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 15),
                    ...allTasks
                        .where((t) => isSameDay(t.dueDate, _selectedDay))
                        .map((task) => TaskCard(task: task)),
                    if (allTasks.where((t) => isSameDay(t.dueDate, _selectedDay)).isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(30.0),
                        child: Center(child: Text("No tasks scheduled.", style: TextStyle(color: Colors.grey))),
                      ),
                  ],
                ),
              )
            ],
          );
        },
      ),
    );
  }
}