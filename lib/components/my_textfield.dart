import 'package:flutter/material.dart';

/// A custom text field widget.
///
/// This widget is a [Padding] that contains a [TextField]. The text field can
/// be configured with a hint text, and it can be used to obscure the text
/// for password fields.
class MyTextField extends StatelessWidget {
  /// The hint text to be displayed in the text field.
  final String hintText;

  /// A boolean value that indicates whether the text should be obscured.
  final bool obscureText;

  /// The controller for the text field.
  final TextEditingController controller;

  /// The focus node for the text field.
  final FocusNode? focusNode;

  /// Creates a [MyTextField] widget.
  ///
  /// The [hintText], [obscureText], and [controller] parameters are required.
  /// The [focusNode] parameter is optional.
  const MyTextField({
    super.key,
    required this.hintText,
    required this.obscureText,
    required this.controller,
    this.focusNode,
  });

  @override
  /// Builds the widget tree for the [MyTextField].
  ///
  /// This method returns a [Padding] that contains a [TextField]. The text
  /// field is styled with a custom border and fill color.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the text field.
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: TextField(
        obscureText: obscureText,
        controller: controller,
        focusNode: focusNode,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide:
                BorderSide(color: Theme.of(context).colorScheme.tertiary),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide:
                BorderSide(color: Theme.of(context).colorScheme.primary),
          ),
          filled: true,
          fillColor: Theme.of(context).colorScheme.secondary,
          hintText: hintText,
          hintStyle: TextStyle(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
