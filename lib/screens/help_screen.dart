import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color darkBg = Color(0xFF1B1412);
    const Color goldAccent = Color(0xFFC19A6B);

    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
          title: const Text("Help Guide"),
          backgroundColor: darkBg,
          foregroundColor: goldAccent),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _helpCard("How to add tasks?",
                "Tap the '+' icon at the bottom and fill details."),
            _helpCard(
                "Cloud Sync", "All your data is saved securely in the cloud."),
            _helpCard("Categories",
                "Filter tasks by tapping category boxes on Dashboard."),
          ],
        ),
      ),
    );
  }

  Widget _helpCard(String title, String desc) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2C221E),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Color(0xFFC19A6B),
                  fontWeight: FontWeight.bold,
                  fontSize: 18)),
          const SizedBox(height: 8),
          Text(desc,
              style: const TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }
}
