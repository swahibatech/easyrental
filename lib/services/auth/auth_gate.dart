import 'package:easyrental/pages/chat_home_page.dart';
import 'package:easyrental/pages/landlord/tedits/pages/home_page_land.dart';
import 'package:easyrental/pages/tenant/topoedits/dashboard/homepagetenant.dart';
import 'package:easyrental/services/auth/login_or_register.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

/// A widget that handles the authentication state of the user.
///
/// If the user is logged in, it redirects them to the appropriate home page
/// based on their email. Otherwise, it shows the login or register page.
class AuthGate extends StatelessWidget {
  /// Creates an [AuthGate] widget.
  ///
  /// The [key] parameter is optional and is used to identify this widget in
  /// the widget tree.
  const AuthGate({super.key});

  @override
  /// Builds the widget tree for the [AuthGate].
  ///
  /// This method uses a [StreamBuilder] to listen to the authentication state
  /// changes from Firebase. If the user is logged in, it redirects them to the
  /// appropriate home page based on their email. Otherwise, it shows the login
  /// or register page.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the current authentication state.
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            // User is logged in
            final user = FirebaseAuth.instance.currentUser;
            if (user != null) {
              // Check user's email
              switch (user.email) {
                case 'tenant@mail.com':
                  return MyHomePageTenant();
                case 'landlord@mail.com':
                  return HomePageLandy();
                default:
                  return ChatHomePage(); // Default page for other users
              }
            } else {
              return LoginOrRegister(); // Show login or register page if user is null
            }
          } else {
            return LoginOrRegister(); // Show login or register page if there's no data
          }
        },
      ),
    );
  }
}
