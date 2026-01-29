import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task_model.dart';
import '../services/database_service.dart';

class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({super.key});
  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  String selectedCat = "Work";
  DateTime selectedDate = DateTime.now();
  bool pushNotify = false;
  bool emailAlert = false;

  // Luxury Theme Colors
  static const Color darkBg = Color(0xFF1B1412); // Deepest Espresso
  static const Color cardColor = Color(0xFF2C221E); // Leather Brown
  static const Color goldAccent = Color(0xFFC19A6B); // Luxury Gold

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg, // ዳራው ጥቁር ቡኒ ሆነ
      appBar: AppBar(
        title: const Text("Create New Task",
            style: TextStyle(color: goldAccent, fontWeight: FontWeight.bold)),
        backgroundColor: darkBg,
        elevation: 0,
        iconTheme: const IconThemeData(color: goldAccent),
      ),
      body: TweenAnimationBuilder(
        duration: const Duration(milliseconds: 600),
        tween: Tween<double>(begin: 0, end: 1),
        builder: (context, double value, child) {
          return Opacity(
            opacity: value,
            child: Transform.translate(
              offset: Offset(0, 20 * (1 - value)),
              child: child,
            ),
          );
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Task Details",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 25),

              // 1. Task Title Box
              _buildLabel("Task Title*"),
              _buildInputContainer(
                child: TextField(
                  controller: _titleController,
                  style: const TextStyle(color: Colors.white),
                  decoration: _inputDecoration("What needs to be done?"),
                ),
              ),

              const SizedBox(height: 20),

              // 2. Description Box
              _buildLabel("Description"),
              _buildInputContainer(
                child: TextField(
                  controller: _descController,
                  maxLines: 3,
                  style: const TextStyle(color: Colors.white),
                  decoration: _inputDecoration("Enter details (optional)"),
                ),
              ),

              const SizedBox(height: 20),

              // 3. Category Selection
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildLabel("Category*"),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Create New +",
                        style: TextStyle(color: goldAccent)),
                  ),
                ],
              ),
              _buildInputContainer(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedCat,
                    isExpanded: true,
                    dropdownColor: cardColor,
                    icon: const Icon(Icons.keyboard_arrow_down,
                        color: goldAccent),
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    items: ["Work", "Personal", "School", "Family"]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) => setState(() => selectedCat = v!),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 4. Due Date Picker
              _buildLabel("Due Date*"),
              _buildInputContainer(
                child: InkWell(
                  onTap: _selectDate,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        DateFormat('MMM dd, yyyy  -  hh:mm a')
                            .format(selectedDate),
                        style: const TextStyle(color: Colors.white),
                      ),
                      const Icon(Icons.calendar_month, color: goldAccent),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 5. Reminder Options
              _buildLabel("Reminder Options"),
              Container(
                decoration: BoxDecoration(
                    color: cardColor, borderRadius: BorderRadius.circular(15)),
                child: Column(
                  children: [
                    _buildSwitchTile("Push Notification", pushNotify,
                        (v) => setState(() => pushNotify = v)),
                    const Divider(color: Colors.white10, height: 1),
                    _buildSwitchTile("Email Alert", emailAlert,
                        (v) => setState(() => emailAlert = v)),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // 6. Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(color: Colors.white24),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)),
                      ),
                      child: const Text("Cancel",
                          style: TextStyle(color: Colors.white70)),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _handleSave,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: goldAccent,
                        foregroundColor: darkBg,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)),
                        elevation: 5,
                      ),
                      child: const Text("Save Task",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(text,
          style:
              const TextStyle(color: goldAccent, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildInputContainer({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: child,
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white24),
      border: InputBorder.none,
    );
  }

  Widget _buildSwitchTile(String title, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      title: Text(title,
          style: const TextStyle(color: Colors.white, fontSize: 15)),
      value: value,
      onChanged: onChanged,
      activeColor: goldAccent,
      inactiveTrackColor: Colors.white10,
    );
  }

  // --- Logic ---

  Future<void> _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
                primary: goldAccent, onPrimary: darkBg, surface: cardColor),
          ),
          child: child!,
        );
      },
    );
    if (date != null) setState(() => selectedDate = date);
  }

  Future<void> _handleSave() async {
    if (_titleController.text.isEmpty) return;
    final user = FirebaseAuth.instance.currentUser;
    await DatabaseService().addTask(
      TaskModel(
        id: '',
        title: _titleController.text,
        categoryId: selectedCat,
        userId: user!.uid,
        dueDate: selectedDate,
      ),
    );
    if (mounted) Navigator.pop(context);
  }
}
