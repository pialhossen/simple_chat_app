import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:simple_chat_app/pages/home_page.dart';
import 'package:simple_chat_app/pages/register_page.dart';
import 'package:simple_chat_app/services/auth_service.dart';
import 'package:simple_chat_app/utilis/helper.dart';
import 'package:simple_chat_app/widgets/alert.dart';
import 'package:simple_chat_app/widgets/my_button.dart';
import 'package:simple_chat_app/widgets/my_textfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  bool loading = false;

  void login(BuildContext context) async {
    bool hasInternet = await isConnected();

    if (!hasInternet) {
      if (!context.mounted) return;
      Alert.show(
        context,
        "No Connection",
        "Please check your internet connection and try again.",
      );
      return; // Stop execution here
    }


    final authService = AuthService();

    try {
      setState(() {
        loading = true;
      });
      await authService.signInWithEmailPassword(
        _emailController.text,
        _passwordController.text,
      );
      setState(() {
        loading = false;
      });
      if (!context.mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    } on FirebaseException catch (e) {
      setState(() {
        loading = false;
      });

      if (!context.mounted) return;

      String message = "An unexpected error occurred.";

      switch (e.code) {
        case 'invalid-credential':
          message = "Incorrect Credentials.";
          break;
        case 'invalid-email':
          message = "The email address is not valid.";
          break;
        case 'user-disabled':
          message = "This user account has been disabled.";
          break;
        case 'too-many-requests':
          message = "Too many failed attempts. Try again later.";
          break;
        case 'network-request-failed':
          message = "Check your internet connection.";
          break;
      }
      Alert.show(context, "Warning", message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.message,
                  size: 60,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 50),
                Text(
                  "Welcome back, you've been missed!",
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 25),
                MyTextField(text: "Email", controller: _emailController),
                const SizedBox(height: 10),
                MyTextField(
                  text: "Password",
                  controller: _passwordController,
                  isObscureText: true,
                ),
                const SizedBox(height: 25),
                MyButton(text: "Login", onTap: () => login(context)),
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Not a member? "),
                    GestureDetector(
                      onTap: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => RegisterPage()),
                      ),
                      child: Text(
                        "Register now",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (loading)
            Container(
              color: Colors.black.withOpacity(0.5), // Dim the background
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}
