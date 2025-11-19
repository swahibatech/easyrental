import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easyrental/components/chat_bubble.dart';
import 'package:easyrental/components/my_textfield.dart';
import 'package:easyrental/services/auth/auth_service.dart';
import 'package:easyrental/services/chatService/chatservices.dart';
import 'package:flutter/material.dart';

/// A page that displays a chat screen between two users.
///
/// This page allows two users to send and receive messages in real-time.
/// The messages are stored in Firestore and are displayed in a [ListView].
class ChatPage extends StatefulWidget {
  /// The email of the user that is being chatted with.
  final String recieverEmail;

  /// The ID of the user that is being chatted with.
  final String recieverID;

  /// Creates a [ChatPage] widget.
  ///
  /// The [recieverEmail] and [recieverID] parameters are required.
  const ChatPage({
    super.key,
    required this.recieverEmail,
    required this.recieverID,
  });

  @override
  /// Creates the mutable state for this widget.
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  /// The controller for the message input field.
  final TextEditingController _messageController = TextEditingController();

  /// The chat service used to send and receive messages.
  final ChatService _chatService = ChatService();

  /// The authentication service used to get the current user.
  final AuthService _authService = AuthService();

  /// The focus node for the message input field.
  FocusNode myFocusNode = FocusNode();

  @override
  /// Initializes the state of the widget.
  void initState() {
    super.initState();

    // Add a listener to the focus node to scroll down when the keyboard is
    // displayed.
    myFocusNode.addListener(() {
      if (myFocusNode.hasFocus) {
        Future.delayed(
          const Duration(
            milliseconds: 500,
          ),
          () => scrollDown(),
        );
      }
    });
  }

  @override
  /// Disposes the resources used by the widget.
  void dispose() {
    myFocusNode.dispose();
    _messageController.dispose();
    super.dispose();
  }

  /// The scroll controller for the message list.
  final ScrollController _scrollController = ScrollController();

  /// Scrolls the message list to the bottom.
  void scrollDown() {
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(seconds: 1),
      curve: Curves.fastOutSlowIn,
    );
  }

  /// Sends a message to the other user.
  void sendMessage() async {
    if (_messageController.text.isNotEmpty) {
      await _chatService.sendMessages(
        widget.recieverID,
        _messageController.text,
      );
      _messageController.clear();
    }
  }

  @override
  /// Builds the widget tree for the [ChatPage].
  ///
  /// This method returns a [Scaffold] that contains an [AppBar], a
  /// [_buildMessageList] widget, and a [_buildUserInput] widget.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the chat page.
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text(widget.recieverEmail),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.grey,
      ),
      body: Column(
        children: [
          Expanded(
            child: _buildMessageList(),
          ),
          _buildUserInput(),
        ],
      ),
    );
  }

  /// Builds the list of messages.
  ///
  /// This method returns a [StreamBuilder] that listens to the message stream
  /// from the chat service. When the stream emits new data, the [ListView] is
  /// rebuilt with the new list of messages.
  Widget _buildMessageList() {
    String senderID = _authService.getCurrentUser()!.uid;
    return StreamBuilder(
      stream: _chatService.getMessages(widget.recieverID, senderID),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Text("Error");
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Text('Loading...');
        }

        return ListView(
          controller: _scrollController,
          children:
              snapshot.data!.docs.map((doc) => _buildMessageItem(doc)).toList(),
        );
      },
    );
  }

  /// Builds a single message item.
  ///
  /// This method returns a [Container] that contains a [ChatBubble].
  /// The alignment of the bubble is determined by whether the message was
  /// sent by the current user.
  ///
  /// The [doc] parameter is the [DocumentSnapshot] for the message.
  ///
  /// Returns a [Widget] that represents the message item.
  Widget _buildMessageItem(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    bool isCurrentUser = data['senderID'] == _authService.getCurrentUser()!.uid;

    var alignment =
        isCurrentUser ? Alignment.centerRight : Alignment.centerLeft;

    return Container(
      alignment: alignment,
      child: Column(
        crossAxisAlignment:
            isCurrentUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          (ChatBubble(
            message: data["message"],
            isCurrentUser: isCurrentUser,
          )),
        ],
      ),
    );
  }

  /// Builds the user input section.
  ///
  /// This method returns a [Padding] that contains a [Row] with a
  /// [MyTextField] and an [IconButton].
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the user input section.
  Widget _buildUserInput() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 50.0),
      child: Row(
        children: [
          Expanded(
            child: MyTextField(
              controller: _messageController,
              hintText: "Type a message",
              obscureText: false,
              focusNode: myFocusNode,
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
            margin: const EdgeInsets.only(right: 25),
            child: IconButton(
              onPressed: sendMessage,
              icon: const Icon(
                Icons.arrow_upward,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
