import 'package:cloud_firestore/cloud_firestore.dart';

/// A class that represents a chat message.
///
/// This class contains the sender's ID and email, the receiver's ID, the
/// message content, and the timestamp of the message.
class Message {
  /// The ID of the user who sent the message.
  final String senderId;

  /// The email of the user who sent the message.
  final String senderEmail;

  /// The ID of the user who received the message.
  final String recieverId;

  /// The content of the message.
  final String message;

  /// The timestamp of the message.
  final Timestamp timestamp;

  /// Creates a [Message] object.
  ///
  /// The [senderId], [senderEmail], [recieverId], [message], and [timestamp]
  /// parameters are required.
  Message({
    required this.senderId,
    required this.senderEmail,
    required this.recieverId,
    required this.message,
    required this.timestamp,
  });

  /// Converts the [Message] object to a map.
  ///
  /// Returns a map that contains the sender's ID and email, the receiver's ID,
  /// the message content, and the timestamp of the message.
  Map<String, dynamic> toMap() {
    return {
      'senderID': senderId,
      'senderEmail': senderEmail,
      'recieverId': recieverId,
      'message': message,
      'timestamp': timestamp,
    };
  }
}
