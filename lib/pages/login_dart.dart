import 'package:chat_app/auth/auth_service.dart';
import 'package:chat_app/components/button.dart';
import 'package:flutter/material.dart';
import 'package:chat_app/components/textfield.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final void Function()? onTap;


  LoginPage({
    super.key,
    required this.onTap,
  });

  void login(BuildContext context) async {
  //   print('Email input: "${_emailController.text}"');
  //   print('Trimmed email input: "${_emailController.text.trim()}"');
  //   print('Email input: "${_passwordController.text}"');
  //   print('Trimmed email input: "${_passwordController.text.trim()}"');

    final authService = AuthService();
    try {
      await authService.signInWithEmailPassword(
        _emailController.text.trim(),   // <-- trim here
        _passwordController.text.trim(), // trim password just in case
      );
    } catch (e) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(e.toString()),
        ),
      );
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
            //logo
            Icon(
              Icons.message,
              size: 80,
              color: Theme.of(context).colorScheme.primary,
            ),
            SizedBox(height: 50,),

            // welcome back message
            Text(
                "Welcome Back",
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 20,
              ),
            ),

            SizedBox(height: 10,),

            MyTextField(
              obsure_text: false,
                place_holder: "Email...",
              controller: _emailController,
            ),

            SizedBox(height: 10,),

            MyTextField(
              obsure_text: true,
                place_holder: "Password...",
              controller: _passwordController,
            ),

            SizedBox(height: 10,),

            MyButton(
                button_text: "Login",
              onTap: () => login(context),
            ),

            SizedBox(height: 10,),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                   "Don't have an account?",
                  style: TextStyle(color: Theme.of(context).colorScheme.secondary,),
                ),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    "Register Now?",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                )
              ],
            )

          ],
        ),
      ),
    );
  }
}
