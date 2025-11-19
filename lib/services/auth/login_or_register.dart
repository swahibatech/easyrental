import 'package:easyrental/pages/login_page.dart';
import 'package:easyrental/pages/register_page.dart';
import 'package:flutter/material.dart';

/// A widget that displays either the login or register page.
///
/// This widget is a stateful widget that toggles between the [LoginPage] and
/// [RegisterPage] when the user taps on the corresponding button.
class LoginOrRegister extends StatefulWidget {
  /// Creates a [LoginOrRegister] widget.
  const LoginOrRegister({super.key});

  @override
  /// Creates the mutable state for this widget.
  State<LoginOrRegister> createState() => _LoginOrRegisterState();
}

class _LoginOrRegisterState extends State<LoginOrRegister> {
  // initially, show the login page
  bool showLoginPage = true;

  // toggle between login and register pages
  void togglePages() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showLoginPage) {
      return LoginPage(
        onTap: togglePages,
      );
    } else {
      return RegisterPage(
        onTap: togglePages,
      );
    }
  }
}
