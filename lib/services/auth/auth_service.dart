import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// A service that handles user authentication using Firebase.
///
/// This class provides methods for signing in, signing up, and signing out
/// users. It also provides a method for getting the current user.
class AuthService {
  /// An instance of the [FirebaseAuth] service.
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// An instance of the [FirebaseFirestore] service.
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Gets the current user.
  ///
  /// Returns the current [User] if they are logged in, otherwise returns `null`.
  User? getCurrentUser() {
    return _auth.currentUser;
  }

  /// Signs in a user with the given [email] and [password].
  ///
  /// Returns a [UserCredential] object if the sign-in is successful.
  /// Throws an exception if the sign-in fails.
  Future<UserCredential> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // save user info in a separate document
      _firestore.collection('Users').doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'email': email,
      });

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.code);
    }
  }

  /// Signs up a new user with the given [email] and [password].
  ///
  /// Returns a [UserCredential] object if the sign-up is successful.
  /// Throws an exception if the sign-up fails.
  Future<UserCredential> signUpWithEmailAndPassword(
      String email, String password) async {
    try {
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // save user info in a separate document
      _firestore.collection('Users').doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'email': email,
        'username': email.split('@')[0],
        'bio': 'Empty bio..',
      });

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.code);
    }
  }

  /// Signs out the current user.
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
