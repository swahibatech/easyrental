import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easyrental/components/text_box.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

/// A page that displays the user's profile information.
///
/// This page allows the user to view and edit their profile information,
/// including their username and bio.
class ProfilePage extends StatefulWidget {
  /// Creates a [ProfilePage] widget.
  const ProfilePage({super.key});

  @override
  /// Creates the mutable state for this widget.
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  /// The current user.
  final currentUser = FirebaseAuth.instance.currentUser!;

  /// The collection of users in Firestore.
  final userCollection = FirebaseFirestore.instance.collection("Users");

  /// Opens a dialog to edit a field in the user's profile.
  ///
  /// The [field] parameter is the name of the field to be edited.
  Future<void> editField(String field) async {
    String newValue = "";
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: Text(
          "Edit $field",
          style: const TextStyle(color: Colors.white),
        ),
        content: TextField(
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: "Enter new $field",
            hintStyle: const TextStyle(color: Colors.grey),
          ),
          onChanged: (value) {
            newValue = value;
          },
        ),
        actions: [
          //cancel btn
          TextButton(
            onPressed: () => Navigator.of(context).pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.white),
            ),
          ),

          //save btn
          TextButton(
            onPressed: () => Navigator.of(context).pop(newValue),
            child: const Text(
              'Save',
              style: TextStyle(color: Colors.white),
            ),
          )
        ],
      ),
    );

    //update in firestore
    if (newValue.trim().isNotEmpty) {
      //only update if text feild has anything mo teng,
      await userCollection.doc(currentUser.email).update({field: newValue});
    }
  }

  @override
  /// Builds the widget tree for the [ProfilePage].
  ///
  /// This method returns a [Scaffold] that contains a [StreamBuilder]
  /// which listens to the user's document in Firestore. The stream builder
  /// returns a [ListView] that displays the user's profile information.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the profile page.
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile Page"),
        backgroundColor: Colors.blue,

      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection("Users").doc(currentUser.email).snapshots(),
        builder: (context, snapshot){
          if(snapshot.hasData){
            //get user data
           // final userData = snapshot.data!.data() as Map<String, dynamic>;
            
            return ListView(
              children: [
                Icon(Icons.person,
                size: 70,
                ),

                const SizedBox(height: 10,),



                //user email

                Text(currentUser.email!,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54),
                ),

                const SizedBox(height: 50,),

                // user details
                Padding(padding: const EdgeInsets.only(left: 25.0),
                child: Text('My Details',
                style: TextStyle(color: Colors.grey[600]),
                ),
                ),

                //username
                MyTextBox(text: 'username of user',
                sectionName: 'username',
                onPressed:() => editField('username')
                ),

                //bio
                MyTextBox(text:'bio',
                sectionName: 'Bio',
                onPressed:() => editField('bio')
                ),


                //rental vacancies



              ],
            );

          }else if(snapshot.hasError){
                  return Center(child: Text('Error${snapshot.error}'),);
                } return const Center(
                  child: CircularProgressIndicator(),
                );

        },
      ),
    );
  }
}