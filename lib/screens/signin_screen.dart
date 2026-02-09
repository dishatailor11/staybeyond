import 'dart:ui';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'login_screen.dart'; // Make sure this path is correct

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final AuthService authService = AuthService();
  bool isLoading = false;

  void _showMessage(String message, {bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: error ? Colors.red.shade600 : Colors.green.shade600,
        content: Text(
          message,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF6EC6CA),
                  Color(0xFF4CA1AF),
                  Color(0xFF2C5364),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.20),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.35),
                      ),
                    ),
                    child: Form(
                      key: _formKey,
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          children: [
                            const Icon(Icons.person_add_alt_1,
                                size: 70, color: Colors.white),
                            const SizedBox(height: 20),

                            _field(nameController, "Full Name", Icons.person),
                            const SizedBox(height: 14),

                            _field(phoneController, "Mobile Number",
                                Icons.phone, TextInputType.phone),
                            const SizedBox(height: 14),

                            _field(emailController, "Email",
                                Icons.email, TextInputType.emailAddress),
                            const SizedBox(height: 14),

                            _field(passwordController, "Password",
                                Icons.lock, TextInputType.text, true),
                            const SizedBox(height: 14),

                            _field(confirmPasswordController,
                                "Confirm Password", Icons.lock_outline,
                                TextInputType.text, true),
                            const SizedBox(height: 30),

                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: isLoading
                                    ? null
                                    : () async {
                                  if (!_formKey.currentState!
                                      .validate()) return;

                                  // Check if passwords match
                                  if (passwordController.text.trim() !=
                                      confirmPasswordController.text.trim()) {
                                    _showMessage(
                                        "Passwords do not match",
                                        error: true);
                                    return;
                                  }

                                  setState(() => isLoading = true);

                                  try {
                                    await authService.signUp(
                                      name: nameController.text.trim(),
                                      email: emailController.text.trim(),
                                      phone: phoneController.text.trim(),
                                      password:
                                      passwordController.text.trim(),
                                    );

                                    _showMessage(
                                        "Account created. Verify your email.");

                                    Navigator.pop(context); // Go back to Login
                                  } on FirebaseAuthException catch (e) {
                                    _showMessage(
                                      e.message ??
                                          "Authentication failed",
                                      error: true,
                                    );
                                  } catch (e) {
                                    _showMessage(
                                      "Failed to save user data. Try again.",
                                      error: true,
                                    );
                                  } finally {
                                    setState(() => isLoading = false);
                                  }
                                },
                                child: isLoading
                                    ? const CircularProgressIndicator(
                                    color: Colors.white)
                                    : const Text("SIGN UP"),
                              ),
                            ),

                            const SizedBox(height: 20),

                            // <-- LOGIN LINK
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Already have an account? ",
                                  style: TextStyle(color: Colors.white),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    // Navigate to Login screen
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) =>
                                          const LoginScreen()),
                                    );
                                  },
                                  child: const Text(
                                    "Login",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(
      TextEditingController c,
      String label,
      IconData icon, [
        TextInputType type = TextInputType.text,
        bool password = false,
      ]) {
    return TextFormField(
      controller: c,
      obscureText: password,
      keyboardType: type,
      validator: (v) => v == null || v.isEmpty ? "Required" : null,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.white),
        filled: true,
        fillColor: Colors.white.withOpacity(0.15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
