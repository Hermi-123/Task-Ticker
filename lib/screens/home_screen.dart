import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dashboard_screen.dart';
import 'tasks_screen.dart';
import 'create_task_screen.dart';
import 'completed_tasks_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import 'help_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final User? user = FirebaseAuth.instance.currentUser;

  static const Color darkBg = Color(0xFF1B1412);
  static const Color goldAccent = Color(0xFFC19A6B);

  final List<Widget> _screens = [
    const DashboardScreen(),
    const TasksScreen(),
    const CreateTaskScreen(),
    const CompletedTasksScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        title: Text("TaskTicker",
            style: TextStyle(color: goldAccent, fontWeight: FontWeight.bold)),
        backgroundColor: darkBg,
        iconTheme: const IconThemeData(color: goldAccent),
        elevation: 0,
      ),
      drawer: Drawer(
        backgroundColor: darkBg,
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF2C221E)),
              accountName: StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .doc(user?.uid)
                    .snapshots(),
                builder: (context, snapshot) {
                  return Text(snapshot.data?.get('fullName') ?? "User",
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18));
                },
              ),
              accountEmail: Text(user?.email ?? "",
                  style: const TextStyle(
                      color: Color.fromARGB(255, 197, 147, 86))),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Color.fromARGB(255, 205, 128, 34),
                child: Icon(Icons.person, color: darkBg, size: 40),
              ),
            ),
            _drawerItem(Icons.dashboard, "Dashboard", 0),
            _drawerItem(Icons.list_alt, "All Tasks", 1),
            _drawerItem(Icons.check_circle, "Completed", 3),
            const Divider(color: Colors.white10),
            _drawerPageItem(Icons.person, "Profile", const ProfileScreen()),
            _drawerPageItem(Icons.settings, "Settings", const SettingsScreen()),
            _drawerPageItem(Icons.help, "Help Guide", const HelpScreen()),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title:
                  const Text("Logout", style: TextStyle(color: Colors.white)),
              onTap: () => FirebaseAuth.instance.signOut().then(
                  (_) => Navigator.pushReplacementNamed(context, '/welcome')),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: darkBg,
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: goldAccent,
        unselectedItemColor: Colors.white24,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month), label: 'Calendar'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Tasks'),
          BottomNavigationBarItem(
              icon: Icon(Icons.add_circle, size: 35), label: 'Add'),
          BottomNavigationBarItem(
              icon: Icon(Icons.check_circle_outline), label: 'Done'),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, int index) {
    return ListTile(
      leading: Icon(icon, color: goldAccent),
      title: Text(title,
          style: const TextStyle(color: Colors.white, fontSize: 16)),
      onTap: () {
        setState(() => _selectedIndex = index);
        Navigator.pop(context);
      },
    );
  }

  Widget _drawerPageItem(IconData icon, String title, Widget page) {
    return ListTile(
      leading: Icon(icon, color: goldAccent),
      title: Text(title,
          style: const TextStyle(color: Colors.white, fontSize: 16)),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (c) => page));
      },
    );
  }
}
