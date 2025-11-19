import 'package:easyrental/components/my_button.dart';
import 'package:easyrental/components/my_textfield.dart';
import 'package:easyrental/pages/guest/screens/home_screen.dart';
import 'package:easyrental/services/auth/auth_service.dart';
import 'package:flutter/material.dart';

/// A page that allows users to log in to the application.
///
/// This page contains two text fields for the user's email and password,
/// a login button, and a link to the registration page.
class LoginPage extends StatelessWidget {
  /// The controller for the email text field.
  final TextEditingController _emailController = TextEditingController();

  /// The controller for the password text field.
  final TextEditingController _pwController = TextEditingController();

  /// A function that is called when the user taps on the "Register Now" link.
  final void Function()? onTap;

  /// Creates a [LoginPage] widget.
  ///
  /// The [onTap] parameter is required.
  LoginPage({
    super.key,
    required this.onTap,
  });

  /// Logs the user in with the given email and password.
  ///
  /// This method uses the [AuthService] to sign the user in. If the login
  /// is successful, the user is navigated to the home page. Otherwise, an
  /// error dialog is shown.
  ///
  /// The [context] parameter is the build context for this widget.
  void login(BuildContext context) async {
    final authService = AuthService();

    try {
      await authService.signInWithEmailAndPassword(
        _emailController.text,
        _pwController.text,
      );
    } catch (e) {
      if (!context.mounted) return;
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(
            e.toString(),
          ),
        ),
      );
    }
  }

  @override
  /// Builds the widget tree for the [LoginPage].
  ///
  /// This method returns a [Scaffold] that contains a [Column] of widgets.
  /// The column contains an image, a welcome message, two text fields, a
  /// login button, and a link to the registration page.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the login page.
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/easyrent.png', // logo path
              width: 180,
              height: 180,
            ),
            const SizedBox(
              height: 30,
            ),
            Text(
              "Welcome back, you've been missed!",
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 16,
              ),
            ),
            const SizedBox(
              height: 25,
            ),
            MyTextField(
              hintText: 'Email',
              obscureText: false,
              controller: _emailController,
            ),
            const SizedBox(
              height: 10,
            ),
            MyTextField(
              hintText: 'Password',
              obscureText: true,
              controller: _pwController,
            ),
            const SizedBox(
              height: 25,
            ),
            MyButton(
              text: "Login",
              onTap: () => login(context),
            ),
            const SizedBox(
              height: 25,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Not a Member? ",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    "Register Now",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            GestureDetector(
             onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => GuestScreen()),
                            );
                          },
              child: Text(
                "Continue as Guest",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
