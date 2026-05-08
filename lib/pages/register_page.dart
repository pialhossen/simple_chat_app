import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:simple_chat_app/pages/home_page.dart';
import 'package:simple_chat_app/pages/login_page.dart';
import 'package:simple_chat_app/services/auth_service.dart';
import 'package:simple_chat_app/utilis/helper.dart';
import 'package:simple_chat_app/widgets/alert.dart';
import 'package:simple_chat_app/widgets/my_button.dart';
import 'package:simple_chat_app/widgets/my_textfield.dart';

class RegisterPage extends StatefulWidget {
  RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool loading = false;

  void register(BuildContext context) async {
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
    final auth = AuthService();
    if (_passwordController.text == _confirmPasswordController.text) {
      try {
        setState(() {
          loading = true;
        });
        await auth.signUpWithEmailPassword(
          _emailController.text,
          _passwordController.text,
        );
        setState(() {
          loading = false;
        });
        if (!context.mounted) return;

        Navigator.pushReplacement(
          // Use pushReplacement so they can't "Go Back" to Register
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      } on FirebaseException catch (e) {
        setState(() {
          loading = false;
        });

        if(!context.mounted) return;

        String message = "Registration failed.";

        switch (e.code) {
          case 'email-already-in-use':
            message = "This email is already registered. Try login.";
            break;
          case 'invalid-email':
            message = "The email address is badly formatted.";
            break;
          case 'weak-password':
            message = "The password is too weak. Try a longer one.";
            break;
          case 'operation-not-allowed':
            message = "Email/Password accounts are not enabled in Firebase.";
            break;
          default:
            message = e.message ?? "An unknown error occurred.";
        }
        Alert.show(context, "Warning", message);
      }
    } else {
      Alert.show(context, "Warning", "Confirm Password Doesn't Match");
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
                  "Let's create an account for you!",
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
                const SizedBox(height: 10),
                MyTextField(
                  text: "Confirm Password",
                  controller: _confirmPasswordController,
                  isObscureText: true,
                ),
                const SizedBox(height: 25),
                MyButton(text: "Register", onTap: () => register(context)),
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account? "),
                    GestureDetector(
                      onTap: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      ),
                      child: Text(
                        "Login now",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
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
