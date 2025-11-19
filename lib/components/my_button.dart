import 'package:flutter/material.dart';

/// A custom button widget.
///
/// This widget is a [GestureDetector] that contains a [Container] with a
/// [Text] widget. The container is styled to look like a button, and the
/// text widget displays the button's label. The button can be tapped to
/// trigger an action.
class MyButton extends StatelessWidget {
  /// The text to be displayed on the button.
  final String text;

  /// The function to be called when the button is tapped.
  final void Function()? onTap;

  /// Creates a [MyButton] widget.
  ///
  /// The [text] parameter is required. The [onTap] parameter is optional.
  const MyButton({
    super.key,
    required this.text,
    this.onTap,
  });

  @override
  /// Builds the widget tree for the [MyButton].
  ///
  /// This method returns a [GestureDetector] that contains a [Container]
  /// with a [Text] widget. The container is styled to look like a button,
  /// and the text widget displays the button's label.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the button.
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary,
        ),
        padding: const EdgeInsets.all(25.0),
        margin: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Center(
          child: Text(text),
        ),
      ),
    );
  }
}
