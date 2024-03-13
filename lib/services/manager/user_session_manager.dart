import 'package:chess_flutter/models/user.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;

class UserSessionManager {
  static User? _user /*= User(
      username: "JIMMY",
      totalGamesPlayed: 0,
      totalGamesWin: 0,
      totalGamesLose: 0,
      elo: 400,
      totalGamesDraw: 0,
      friends: [],
      profileImagesUrl:
          "https://firebasestorage.googleapis.com/v0/b/chess-flutter-b0941.appspot.com/o/images%2Fprofile-images%2Fdefault-profile-image.jpg?alt=media&token=7414b7e3-baf4-4bb1-810c-29b83afcf248")*/;

  static Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    _user = null;
  }

  static Future<void> changeProfileImage(String url) async {
    (user as User).setProfileImageUrl(url);
    await updateUserData();
  }

  static Future<void> changeUsername(String username) async {
    (user as User).setUsername(username);
    await updateUserData();
  }

  static Future<void> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      final credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      var db = FirebaseFirestore.instance;
      _user = User.fromMap(
          (await db.collection("users").doc(credential.user?.uid).get())
              .data()!);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
      }
    }
  }

Future<void> createUserWithEmailAndPassword(
      String email, String password) async {
    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      var uid = credential.user?.uid;
      if (uid != null) {
        _user = User(
            username: generateUniqueUsername(),
            totalGamesPlayed: 0,
            totalGamesWin: 0,
            totalGamesLose: 0,
            elo: 400,
            totalGamesDraw: 0,
            friends: <String>[],
            profileImagesUrl:
                "https://firebasestorage.googleapis.com/v0/b/chess-flutter-b0941.appspot.com/o/images%2Fprofile-images%2Fdefault-profile-image.jpg?alt=media&token=7414b7e3-baf4-4bb1-810c-29b83afcf248");
        var db = FirebaseFirestore.instance;
        db.collection("users").doc(uid).set(user.toMap());
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
  }

  static Future<void> updateUserData() async {
    await FirebaseFirestore.instance
        .collection("users")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .update(_user!.toMap());
    await FirebaseFirestore.instance
        .collection("users")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .get()
        .then(
            (doc) => _user = User.fromMap(doc.data() as Map<String, dynamic>));
  }
  String generateUniqueUsername() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
  static get user => _user;
}
