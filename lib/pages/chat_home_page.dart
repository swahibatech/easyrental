import 'package:easyrental/components/mydrawer.dart';
import 'package:easyrental/components/user_tile.dart';
import 'package:easyrental/pages/chatpage.dart';
import 'package:easyrental/services/auth/auth_service.dart';
import 'package:easyrental/services/chatService/chatservices.dart';
import 'package:flutter/material.dart';

/// The home page for the chat feature.
///
/// This page displays a list of users that the current user can chat with.
/// When a user is tapped, the [ChatPage] is pushed onto the navigation stack.
class ChatHomePage extends StatelessWidget {
  /// Creates a [ChatHomePage] widget.
  ChatHomePage({super.key});

  /// The chat service used to get the list of users.
  final ChatService _chatService = ChatService();

  /// The authentication service used to get the current user.
  final AuthService _authService = AuthService();

  @override
  /// Builds the widget tree for the [ChatHomePage].
  ///
  /// This method returns a [Scaffold] that contains an [AppBar], a [MyDrawer],
  /// and a [_buildUserList] widget.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the chat home page.
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text('Inbox'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.grey,
      ),
      drawer: const MyDrawer(),
      body: _buildUserList(),
    );
  }

  /// Builds the list of users.
  ///
  /// This method returns a [StreamBuilder] that listens to the user stream from
  /// the chat service. When the stream emits new data, the [ListView] is
  /// rebuilt with the new list of users.
  Widget _buildUserList() {
    return StreamBuilder(
      stream: _chatService.getUserStream(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Text('error');
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Text("Loading..");
        }

        return ListView(
          children: snapshot.data!
              .map<Widget>((userData) => _buildUserListItem(userData, context))
              .toList(),
        );
      },
    );
  }

  /// Builds a list item for a single user.
  ///
  /// This method returns a [UserTile] that displays the user's email.
  /// When the tile is tapped, the [ChatPage] is pushed onto the navigation
  /// stack.
  ///
  /// The [userData] parameter is a map that contains the user's data.
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the user list item.
  Widget _buildUserListItem(
      Map<String, dynamic> userData, BuildContext context) {
    // display all users except current user
    if (userData["email"] != _authService.getCurrentUser()!.email) {
      return UserTile(
        text: userData['email'],
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatPage(
                recieverEmail: userData["email"],
                recieverID: userData["uid"],
              ),
            ),
          );
        },
      );
    } else {
      return Container();
    }
  }
}
