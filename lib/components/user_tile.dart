import 'package:flutter/material.dart';

/// A widget that displays a user's name in a tile.
///
/// This widget is a [GestureDetector] that contains a [Container] with a
/// [Row] of widgets. The row contains an [Icon] and a [Text] widget that
/// displays the user's name. The tile can be tapped to trigger an action.
class UserTile extends StatelessWidget {
  /// The name of the user to be displayed in the tile.
  final String text;

  /// The function to be called when the tile is tapped.
  final void Function()? onTap;

  /// Creates a [UserTile] widget.
  ///
  /// The [text] parameter is required. The [onTap] parameter is optional.
  const UserTile({
    super.key,
    required this.text,
    this.onTap,
  });

  @override
  /// Builds the widget tree for the [UserTile].
  ///
  /// This method returns a [GestureDetector] that contains a [Container]
  /// with a [Row] of widgets. The row contains an [Icon] and a [Text]
  /// widget that displays the user's name.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the user tile.
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(
          vertical: 5,
          horizontal: 25,
        ),
        padding: EdgeInsets.all(20),
        child: Row(
          children: [
            const Icon(Icons.person),
            Text(text),
          ],
        ),
      ),
    );
  }
}
