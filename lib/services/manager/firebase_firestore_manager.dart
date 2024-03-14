import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseFirestoreManager {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<bool> usernameExists(String username) async {
    var result = await _firestore
        .collection('users')
        .where('username', isEqualTo: username)
        .get();
    return result.docs.isNotEmpty;
  }

  Future<void> uidForUserThatUsernameMatchString(String text) async {
    final data = await _firestore
        .collection("users")
        .where("username", isGreaterThanOrEqualTo: text)
        .get();
    for (var doc in data.docs) {
      print(doc["username"]);
    }
  }
}
