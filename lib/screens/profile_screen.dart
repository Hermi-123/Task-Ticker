import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color darkBg = Color(0xFF1B1412);
    const Color goldAccent = Color(0xFFC19A6B);
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
          title: const Text("My Profile"),
          backgroundColor: darkBg,
          foregroundColor: goldAccent),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user?.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return const Center(
                child: CircularProgressIndicator(color: goldAccent));
          var data = snapshot.data!;
          return Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 60,
                  backgroundColor: goldAccent,
                  child: Icon(Icons.person, size: 70, color: darkBg),
                ),
                const SizedBox(height: 25),
                Text(data['fullName'],
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold)),
                Text(user?.email ?? "",
                    style: const TextStyle(color: goldAccent)),
                const SizedBox(height: 40),
                _profileCard(Icons.email, "Email", user?.email ?? ""),
                _profileCard(Icons.verified_user, "Status", "Premium Member"),
                const Spacer(),
                Text("TaskTicker v1.0",
                    style: TextStyle(color: Colors.white.withOpacity(0.2))),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _profileCard(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          color: const Color(0xFF2C221E),
          borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFC19A6B)),
          const SizedBox(width: 15),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title,
                style: const TextStyle(color: Colors.white38, fontSize: 12)),
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold)),
          ])
        ],
      ),
    );
  }
}
