import 'package:chat_app/auth/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:chat_app/components/textfield.dart';
import 'package:chat_app/components/button.dart';

class RegisterPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final void Function()? onTap;

  RegisterPage({
    super.key,
    required this.onTap,
  });

  void register(BuildContext context) async {
    final authService = AuthService();

    if (_passwordController.text.trim() == _confirmPasswordController.text.trim()) {
      try {
        authService.signUpWithEmailPassword(_emailController.text, _passwordController.text);
      } catch (e) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(e.toString()),
          ),
        );
      }
    } else {
      showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text("Passwords Don't Match!"),
          ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lock,
              size: 80,
              color: Theme.of(context).colorScheme.primary,
            ),
            SizedBox(height: 50),

            Text(
              "Create an Account",
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 10),

            MyTextField(
              obsure_text: false,
              place_holder: "Email...",
              controller: _emailController,
            ),
            SizedBox(height: 10),

            MyTextField(
              obsure_text: true,
              place_holder: "Password...",
              controller: _passwordController,
            ),
            SizedBox(height: 10),

            MyTextField(
              obsure_text: true,
              place_holder: "Confirm Password...",
              controller: _confirmPasswordController,
            ),
            SizedBox(height: 10),

            MyButton(
              button_text: "Register",
              onTap: () => register(context),
            ),
            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account?",
                  style: TextStyle(color: Theme.of(context).colorScheme.secondary),
                ),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    " Login here",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
