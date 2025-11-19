import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easyrental/models/message.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// A service that handles chat-related operations using Firebase.
///
/// This class provides methods for getting a stream of users, sending messages,
/// and getting a stream of messages for a chat room.
class ChatService {
  /// An instance of the [FirebaseFirestore] service.
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// An instance of the [FirebaseAuth] service.
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Gets a stream of users from the 'Users' collection in Firestore.
  ///
  /// Returns a [Stream] of a list of maps, where each map represents a user.
  Stream<List<Map<String, dynamic>>> getUserStream() {
    return _firestore.collection("Users").snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        // go through each individual user
        final user = doc.data();
        return user;
      }).toList();
    });
  }

  /// Sends a message to the user with the given [receiverId].
  ///
  /// The [message] parameter is the content of the message to be sent.
  Future<void> sendMessages(String recieverId, String message) async {
    final String currentUserID = _auth.currentUser!.uid;
    final String currentUserEmail = _auth.currentUser!.email!;
    final Timestamp timestamp = Timestamp.now();

    Message newMessage = Message(
      senderId: currentUserID,
      senderEmail: currentUserEmail,
      recieverId: recieverId,
      message: message,
      timestamp: timestamp,
    );

    List<String> ids = [currentUserID, recieverId];
    ids.sort();
    String chatRoomID = ids.join('_');

    await _firestore
        .collection("chat_rooms")
        .doc(chatRoomID)
        .collection("messages")
        .add(
          newMessage.toMap(),
        );
  }

  /// Gets a stream of messages for the chat room between the given [userID]
  /// and [otherUserID].
  ///
  /// Returns a [Stream] of [QuerySnapshot] objects, where each object
  /// represents a snapshot of the messages in the chat room.
  Stream<QuerySnapshot> getMessages(
    String userID,
    String otherUserID,
  ) {
    List<String> ids = [userID, otherUserID];
    ids.sort();
    String chatRoomID = ids.join('_');

    return _firestore
        .collection("chat_rooms")
        .doc(chatRoomID)
        .collection('messages')
        .orderBy("timestamp", descending: false)
        .snapshots();
  }
}
