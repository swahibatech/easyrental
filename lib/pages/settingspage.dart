import 'package:easyrental/themes/theme_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// A page that allows users to change the application's settings.
///
/// This page contains a switch that allows the user to toggle between
/// dark and light mode.
class SettingsPage extends StatelessWidget {
  /// Creates a [SettingsPage] widget.
  const SettingsPage({super.key});

  @override
  /// Builds the widget tree for the [SettingsPage].
  ///
  /// This method returns a [Scaffold] that contains a [Container] with a
  /// [Row] of widgets. The row contains a [Text] widget and a
  /// [CupertinoSwitch] that allows the user to toggle between dark and
  /// light mode.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the settings page.
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.grey,
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.circular(8),
        ),
        margin: const EdgeInsets.all(25),
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Dark Mode"),
            CupertinoSwitch(
              value:
                  Provider.of<ThemeProvider>(context, listen: false).isDarkMode,
              onChanged: (value) =>
                  Provider.of<ThemeProvider>(context, listen: false)
                      .toggleTheme(),
            )
          ],
        ),
      ),
    );
  }
}
