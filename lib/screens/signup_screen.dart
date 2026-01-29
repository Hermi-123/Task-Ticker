import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLoading = false;
  bool _isPasswordVisible = false;
  bool _isConfirmVisible = false;

  // Luxury Theme Colors
  static const Color darkBg = Color(0xFF1B1412); // Deep Espresso
  static const Color cardColor = Color(0xFF2C221E); // Deep Leather Brown
  static const Color goldAccent = Color(0xFFC19A6B); // Luxury Gold

  Future<void> _handleSignUp() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      // 1. Create User in Firebase Authentication
      final userCred =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      // 2. Save additional user info in Firestore
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userCred.user!.uid)
          .set({
        'fullName': _nameController.text.trim(),
        'email': _emailController.text.trim(),
        'createdAt': FieldValue.serverTimestamp(),
        'profilePicturePath': null,
      });

      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text("Error: ${e.toString()}"),
              backgroundColor: Colors.redAccent),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        backgroundColor: darkBg,
        elevation: 0,
        iconTheme: const IconThemeData(color: goldAccent),
      ),
      body: TweenAnimationBuilder(
        duration: const Duration(milliseconds: 800),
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
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Create Account",
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: goldAccent,
                      letterSpacing: -1),
                ),
                const Text(
                  "Join TaskTicker and organize your life.",
                  style: TextStyle(color: Colors.white54, fontSize: 16),
                ),
                const SizedBox(height: 40),

                // 1. FULL NAME
                _buildLabel("Full Name*"),
                _buildInputContainer(
                  child: TextFormField(
                    controller: _nameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: _inputDecoration(
                        "Enter your name", Icons.person_outline),
                    validator: (v) =>
                        v!.isEmpty ? "Please enter your name" : null,
                  ),
                ),
                const SizedBox(height: 20),

                // 2. EMAIL
                _buildLabel("Email Address*"),
                _buildInputContainer(
                  child: TextFormField(
                    controller: _emailController,
                    style: const TextStyle(color: Colors.white),
                    keyboardType: TextInputType.emailAddress,
                    decoration: _inputDecoration(
                        "abebe@gmail.com", Icons.email_outlined),
                    validator: (v) => !v!.contains("@gmail.com")
                        ? "Use a valid @gmail.com"
                        : null,
                  ),
                ),
                const SizedBox(height: 20),

                // 3. PASSWORD
                _buildLabel("Create Password*"),
                _buildInputContainer(
                  child: TextFormField(
                    controller: _passwordController,
                    obscureText: !_isPasswordVisible,
                    style: const TextStyle(color: Colors.white),
                    decoration:
                        _inputDecoration("Enter password", Icons.lock_outline)
                            .copyWith(
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: goldAccent.withOpacity(0.6),
                          size: 20,
                        ),
                        onPressed: () => setState(
                            () => _isPasswordVisible = !_isPasswordVisible),
                      ),
                    ),
                    validator: (v) =>
                        v!.length < 6 ? "Minimum 6 characters" : null,
                  ),
                ),
                const SizedBox(height: 20),

                // 4. CONFIRM PASSWORD
                _buildLabel("Verify Password*"),
                _buildInputContainer(
                  child: TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: !_isConfirmVisible,
                    style: const TextStyle(color: Colors.white),
                    decoration: _inputDecoration(
                            "Re-type password", Icons.verified_user_outlined)
                        .copyWith(
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isConfirmVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: goldAccent.withOpacity(0.6),
                          size: 20,
                        ),
                        onPressed: () => setState(
                            () => _isConfirmVisible = !_isConfirmVisible),
                      ),
                    ),
                    validator: (v) {
                      if (v!.isEmpty) return "Please confirm password";
                      if (v != _passwordController.text)
                        return "Passwords do not match!";
                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 40),

                // 5. SIGN UP BUTTON
                _isLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: goldAccent))
                    : SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: _handleSignUp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: goldAccent,
                            foregroundColor: darkBg,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15)),
                            elevation: 5,
                          ),
                          child: const Text(
                            "CREATE ACCOUNT",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                letterSpacing: 1),
                          ),
                        ),
                      ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- UI Helpers ---

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(text,
          style: const TextStyle(
              color: goldAccent, fontWeight: FontWeight.bold, fontSize: 14)),
    );
  }

  Widget _buildInputContainer({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 2),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: child,
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white24, fontSize: 15),
      prefixIcon: Icon(icon, color: goldAccent.withOpacity(0.6), size: 20),
      border: InputBorder.none,
      errorStyle: const TextStyle(color: Colors.redAccent, fontSize: 12),
    );
  }
}
