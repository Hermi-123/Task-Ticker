import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color darkBg = Color(0xFF1B1412);
    const Color goldAccent = Color(0xFFC19A6B);

    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
          title: const Text("Settings"),
          backgroundColor: darkBg,
          foregroundColor: goldAccent),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text("Preference",
              style: TextStyle(color: goldAccent, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _settingsTile(Icons.dark_mode, "Dark Mode", "Always On"),
          _settingsTile(Icons.language, "Language", "English"),
          const SizedBox(height: 30),
          const Text("Security",
              style: TextStyle(color: goldAccent, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _settingsTile(
              Icons.lock, "Change Password", "Update your credentials"),
          _settingsTile(
              Icons.delete_forever, "Delete Account", "Permanent action"),
        ],
      ),
    );
  }

  Widget _settingsTile(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
          color: const Color(0xFF2C221E),
          borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFC19A6B)),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white38)),
        trailing: const Icon(Icons.arrow_forward_ios,
            size: 14, color: Colors.white24),
      ),
    );
  }
}
