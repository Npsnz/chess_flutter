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

  
}