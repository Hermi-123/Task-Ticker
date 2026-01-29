import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

// These are relative imports. They look inside your 'lib/screens' folder.
import 'screens/welcome_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const TaskTickerApp());
}

class TaskTickerApp extends StatelessWidget {
  const TaskTickerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TaskTicker',
      // በ main.dart ውስጥ ያለውን Theme ተካው
      theme: ThemeData(
        useMaterial3: true,
        brightness:
            Brightness.dark, // This makes the status bar and system icons white
        scaffoldBackgroundColor:
            const Color(0xFF1B1412), // Deepest Espresso Brown
        primaryColor: const Color(0xFF3E2723),

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3E2723),
          primary: const Color(0xFF3E2723),
          secondary:
              const Color.fromARGB(255, 191, 142, 83), // Tan/Gold for accents
          surface: const Color(0xFF2C221E), // Card Background
          brightness: Brightness.dark,
        ),

        // Global AppBar style
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1B1412),
          foregroundColor: Color(0xFFC19A6B), // Gold title
          elevation: 0,
          centerTitle: true,
        ),

        // Global Bottom Navigation style
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF1B1412),
          selectedItemColor: Color(0xFFC19A6B),
          unselectedItemColor: Colors.white24,
          type: BottomNavigationBarType.fixed,
        ),

        // Style for all Text to be readable on dark background
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white70),
          headlineMedium:
              TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      // Logic: If user is logged in, show HomeScreen, else show WelcomeScreen
      home: FirebaseAuth.instance.currentUser != null
          ? const HomeScreen()
          : const WelcomeScreen(),

      routes: {
        '/welcome': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
