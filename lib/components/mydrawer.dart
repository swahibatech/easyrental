import 'package:easyrental/pages/profilepage.dart';
import 'package:easyrental/pages/settingspage.dart';
import 'package:easyrental/services/auth/auth_service.dart';
import 'package:flutter/material.dart';

/// A custom drawer widget.
///
/// This widget is a [Drawer] that contains a list of items that the user can
/// navigate to. The drawer also contains a logout button that signs the user
/// out of the application.
class MyDrawer extends StatelessWidget {
  /// Creates a [MyDrawer] widget.
  const MyDrawer({super.key});

  /// Signs the user out of the application.
  void logout() async {
    final authService = AuthService();

    await authService.signOut();
  }

  @override
  /// Builds the widget tree for the [MyDrawer].
  ///
  /// This method returns a [Drawer] that contains a [Column] of widgets.
  /// The column contains a [DrawerHeader], a list of [ListTile]s, and a
  /// logout button.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the drawer.
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              DrawerHeader(
                child: Center(
                  child: Icon(
                    Icons.message,
                    color: Theme.of(context).colorScheme.primary,
                    size: 64,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  title: Text("H O M E"),
                  leading: const Icon(Icons.home),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ),

              //profile
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  title: Text("P R O F I L E"),
                  leading: const Icon(Icons.home),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProfilePage(),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  title: Text("S E T T I N G S"),
                  leading: const Icon(Icons.settings),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SettingsPage(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 25.0,
              bottom: 25.0,
            ),
            child: ListTile(
              title: Text("L O G O U T"),
              leading: const Icon(Icons.logout),
              onTap: logout,
            ),
          ),
        ],
      ),
    );
  }
}
