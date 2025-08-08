import 'package:chat_app/pages/login_dart.dart';
import 'package:chat_app/pages/register_page.dart';
import 'package:flutter/material.dart';
class LoginRegisterToogle extends StatefulWidget {
  const LoginRegisterToogle({super.key});

  @override
  State<LoginRegisterToogle> createState() => _LoginRegisterToogleState();
}

class _LoginRegisterToogleState extends State<LoginRegisterToogle> {

  bool showLoginPage = true;

  void togglePage() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }
  @override
  Widget build(BuildContext context) {
    if (showLoginPage) {
      return LoginPage(
        onTap: togglePage,
      );
    } else {
      return RegisterPage(
        onTap: togglePage,
      );
    }
  }
}
