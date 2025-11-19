import 'package:easyrental/components/my_button.dart';
import 'package:easyrental/components/my_textfield.dart';
import 'package:easyrental/services/auth/auth_service.dart';
import 'package:flutter/material.dart';

/// A page that allows users to register for a new account.
///
/// This page contains text fields for the user's email, password, and
/// password confirmation. It also contains a register button and a link
/// to the login page.
class RegisterPage extends StatelessWidget {
  /// The controller for the email text field.
  final TextEditingController _emailController = TextEditingController();

  /// The controller for the password text field.
  final TextEditingController _pwController = TextEditingController();

  /// The controller for the password confirmation text field.
  final TextEditingController _confirmPwController = TextEditingController();

  /// A function that is called when the user taps on the "Login Now" link.
  final void Function()? onTap;

  /// Creates a [RegisterPage] widget.
  ///
  /// The [onTap] parameter is required.
  RegisterPage({super.key, required this.onTap});

  /// Registers a new user with the given email and password.
  ///
  /// This method uses the [AuthService] to sign the user up. If the
  /// registration is successful, the user is navigated to the home page.
  /// Otherwise, an error dialog is shown.
  ///
  /// The [context] parameter is the build context for this widget.
  void register(BuildContext context) async {
    final authService = AuthService();

    if (_pwController.text == _confirmPwController.text) {
      try {
        await authService.signUpWithEmailAndPassword(
          _emailController.text,
          _pwController.text,
        );
      } catch (e) {
        if (!context.mounted) return;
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
        builder: (context) => const AlertDialog(
          title: Text("Your Passwords don't match"),
        ),
      );
    }
  }

  @override
  /// Builds the widget tree for the [RegisterPage].
  ///
  /// This method returns a [Scaffold] that contains a [Column] of widgets.
  /// The column contains an image, a welcome message, three text fields, a
  /// register button, and a link to the login page.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the register page.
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
              height: 30),
            Text(
              "Let's create an account for you",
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
              height: 10,
            ),
            MyTextField(
              hintText: 'Confirm password',
              obscureText: true,
              controller: _confirmPwController,
            ),
            const SizedBox(
              height: 25,
            ),
            MyButton(
              text: "Register",
              onTap: () => register(context),
            ),
            const SizedBox(
              height: 25,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account? ",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    "Login Now",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
