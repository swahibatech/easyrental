import 'package:easyrental/firebase_options.dart';
import 'package:easyrental/services/auth/auth_gate.dart';
import 'package:easyrental/themes/theme_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// The entry point of the application.
///
/// This function initializes Firebase and runs the [MyApp] widget.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

/// The root widget of the application.
///
/// This widget is a [StatelessWidget] that returns a [MaterialApp].
/// The [MaterialApp] is configured with the [AuthGate] as the home page
/// and the theme from the [ThemeProvider].
class MyApp extends StatelessWidget {
  /// Creates a [MyApp] widget.
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  /// Builds the widget tree for the [MyApp].
  ///
  /// This method returns a [MaterialApp] that is configured with the
  /// [AuthGate] as the home page and the theme from the [ThemeProvider].
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the application.
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthGate(),
      theme: Provider.of<ThemeProvider>(context).themeData,
    );
  }
}
