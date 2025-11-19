import 'package:flutter/material.dart';

/// A widget that displays a square tile with an image.
///
/// This widget is a [Container] that is styled to look like a square tile.
/// It contains an [Image] widget that displays an image from the given
/// [imagePath].
class SquareTile extends StatelessWidget {
  /// The path to the image to be displayed in the tile.
  final String imagePath;

  /// Creates a [SquareTile] widget.
  ///
  /// The [imagePath] parameter is required.
  const SquareTile({
    super.key,
    required this.imagePath,
  });

  @override
  /// Builds the widget tree for the [SquareTile].
  ///
  /// This method returns a [Container] that is styled to look like a square
  /// tile. The container contains an [Image] widget that displays an image
  /// from the given [imagePath].
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the square tile.
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey[200],
      ),
      child: Image.asset(
        imagePath,
        height: 40,
      ),
    );
  }
}
