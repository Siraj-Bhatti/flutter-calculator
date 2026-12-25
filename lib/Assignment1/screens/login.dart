import 'package:flutter/material.dart';

import '../Lists/all_lists.dart';
import 'dashboard.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Text fields se data lene ke liye controllers
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  // Password chupana ya dikhana
  bool hidePassword = true;

  // Neeche message dikhane ke liye
  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  // Login button dabane par ye chalega
  void login() {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    // 1. Khali fields check
    if (email.isEmpty || password.isEmpty) {
      showMessage('Please enter email/registration no. and password');
      return;
    }

    // 2. List mein user dhoondna
    bool found = false;
    for (int i = 0; i < userList.length; i++) {
      if (userList[i].email.toLowerCase() == email.toLowerCase() &&
          userList[i].password == password) {
        found = true;
        break;
      }
    }

    // 3. Result
    if (found) {
      emailController.clear();
      passwordController.clear();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardScreen()),
      );
    } else {
      showMessage('Invalid email or password.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF4FF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 30),

              // Logo
              const Icon(Icons.school, size: 90, color: Color(0xFF0B2A6B)),

              // Title
              const Text(
                'Attendance\nManagement',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0B2A6B),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Track  •  Manage  •  Grow',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
              const SizedBox(height: 10),
              const Text(
                'Smarter Attendance for a Brighter Tomorrow',
                style: TextStyle(fontSize: 12, color: Color(0xFF0B2A6B)),
              ),
              const SizedBox(height: 25),

              // Email field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    hintText: 'Email or Registration No.',
                    prefixIcon: Icon(Icons.mail_outline),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Password field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: TextField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                        hidePassword ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Login button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1565D8),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text(
                      'Login  →',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // Neeche university ki picture
              Image.asset(
                'lib/assets/images/a1.jpg',
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ],
          ),
        ),
      ),
    );
  }
}