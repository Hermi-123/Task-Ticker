import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Luxury Theme Colors
    const Color darkBg = Color(0xFF1B1412); // Deep Espresso
    const Color goldAccent = Color(0xFFC19A6B); // Metallic Gold

    final double screenWidth = MediaQuery.of(context).size.width;
    final double buttonWidth = screenWidth * 0.75;

    return Scaffold(
      backgroundColor: darkBg,
      body: TweenAnimationBuilder(
        duration: const Duration(milliseconds: 1000),
        tween: Tween<double>(begin: 0, end: 1),
        builder: (context, double value, child) {
          return Opacity(
            opacity: value,
            child: Transform.translate(
              offset: Offset(0, 30 * (1 - value)),
              child: child,
            ),
          );
        },
        child: Container(
          width: double.infinity,
          height: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 1. APP LOGO / ICON
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: goldAccent.withOpacity(0.1),
                  border:
                      Border.all(color: goldAccent.withOpacity(0.2), width: 2),
                ),
                child: const Icon(
                  Icons.task_alt_rounded,
                  size: 100,
                  color: goldAccent,
                ),
              ),

              const SizedBox(height: 40),

              // 2. WELCOME TEXT
              const Text(
                "TaskTicker",
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w900,
                  color: goldAccent,
                  letterSpacing: -1.5,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Master your productivity with elegance.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                  fontWeight: FontWeight.w300,
                  letterSpacing: 0.5,
                ),
              ),

              const SizedBox(height: 60),

              // 3. SIGN UP BUTTON (SOLID GOLD)
              SizedBox(
                width: buttonWidth,
                height: 55,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/signup'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: goldAccent,
                    foregroundColor: darkBg,
                    elevation: 5,
                    shadowColor: goldAccent.withOpacity(0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    "GET STARTED",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        letterSpacing: 1),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 4. LOG IN BUTTON (OUTLINED GOLD)
              SizedBox(
                width: buttonWidth,
                height: 55,
                child: OutlinedButton(
                  onPressed: () => Navigator.pushNamed(context, '/login'),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: goldAccent, width: 1.5),
                    foregroundColor: goldAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    "LOG IN",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        letterSpacing: 1),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // 5. FOOTER TEXT
              Text(
                "Powered by Firebase Cloud Sync",
                style: TextStyle(
                  color: Colors.white.withOpacity(0.2),
                  fontSize: 12,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
