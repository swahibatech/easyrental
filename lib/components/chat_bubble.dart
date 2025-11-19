import 'package:flutter/material.dart';

/// A widget that displays a chat message in a bubble.
///
/// This widget is used to display a chat message in a bubble. The bubble can
/// be styled to indicate whether the message was sent by the current user or
/// by another user.
class ChatBubble extends StatelessWidget {
  /// The message to be displayed in the bubble.
  final String message;

  /// A boolean value that indicates whether the message was sent by the current
  /// user.
  final bool isCurrentUser;

  /// Creates a [ChatBubble] widget.
  ///
  /// The [message] and [isCurrentUser] parameters are required.
  const ChatBubble({
    super.key,
    required this.message,
    required this.isCurrentUser,
  });

  @override
  /// Builds the widget tree for the [ChatBubble].
  ///
  /// This method returns a [Container] that contains a [Text] widget. The
  /// container is styled to look like a chat bubble, and the text widget
  /// displays the message.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the chat bubble.
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isCurrentUser ? Colors.green : Colors.grey.shade500,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
      child: Text(
        message,
        style: TextStyle(
          color: Colors.white,
        ),
      ),
    );
  }
}
