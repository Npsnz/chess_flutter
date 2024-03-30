import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseFirestoreManager {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  

  Future<bool> usernameExists(String username) async {
    var result = await _firestore
        .collection('users')
        .where('username', isEqualTo: username)
        .get();
    return result.docs.isNotEmpty;
  }

  Future<List<dynamic>>
      getUserbyUsername(String text) async {
    final data = await _firestore
        .collection("users")
        .where("username", isGreaterThanOrEqualTo: text)
        .get();
    return data.docs.map((doc) => doc.id).toList();
  }

  //find username by uid
  Future<Map<String, dynamic>> getUserByUid(
      String uid) async {
    final data = await _firestore.collection("users").doc(uid).get();
    return data.data()!;
  }

  void addFriend(String uid){
    _firestore.collection("users").doc(uid).update({"alreadyReadAllMessage": false});
  }
}
