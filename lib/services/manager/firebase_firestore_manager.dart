import 'package:chess_flutter/models/message.dart';
import 'package:chess_flutter/models/room.dart';
import 'package:chess_flutter/services/manager/user_session_manager.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

class FirebaseFirestoreManager {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<bool> usernameExists(String username) async {
    var result = await _firestore
        .collection('users')
        .where('username', isEqualTo: username)
        .get();
    return result.docs.isNotEmpty;
  }

  Future<List<Map<String, dynamic>>> getRoomByRoomId(String roomId) async {
    final data = await _firestore
        .collection("rooms")
        .where("roomId", isGreaterThanOrEqualTo: roomId)
        .where("roomType", isEqualTo: "public")
        .get();
    return data.docs.map((doc) => doc.data()).toList();
  }

  Future<List<dynamic>> getUserbyUsername(String text) async {
    final data = await _firestore
        .collection("users")
        .where("username", isGreaterThanOrEqualTo: text)
        .get();
    return data.docs.map((doc) => doc.id).toList();
  }

  //find username by uid
  Future<Map<String, dynamic>> getUserByUid(String uid) async {
    final data = await _firestore.collection("users").doc(uid).get();
    return data.data()!;
  }

  Future<void> notifyUser(String uid) async {
    await _firestore.collection("users").doc(uid).update({
      "alreadyReadAllMessage": false,
    });
  }

  Future<void> fetchRoomListData(List<Map<String, dynamic>> roomList) async {
    roomList = [];
    FirebaseFirestore.instance.collection("rooms").get().then((value) {
      for (var element in value.docs) {
        roomList.add(element.data());
      }
    });
  }

  Future<Map<String, dynamic>> fetchRoomData(
      Map<String, dynamic> roomMap) async {
    Map<String, dynamic> roomData = {};
    await FirebaseFirestore.instance
        .collection("rooms")
        .doc(roomMap["roomId"])
        .get()
        .then((value) {
      roomData = value.data()!;
    });
    return roomData;
  }

  Future<void> updateElo(String gameResult, String winnerUid, String currentUid,
      int myElo, double DP, int K) async {
    if (gameResult == 'Draw') {
      await _firestore.collection("users").doc(currentUid).update({
        "totalGamesPlayed": FieldValue.increment(1),
        "totalGamesDraw": FieldValue.increment(1),
        "elo": myElo + (K * (0.5 - DP)).round(),
      });
    } else {
      if (winnerUid == currentUid) {
        await _firestore.collection("users").doc(currentUid).update({
          "totalGamesPlayed": FieldValue.increment(1),
          "totalGamesWin": FieldValue.increment(1),
          "elo": myElo + (K * DP).round(),
        });
      } else {
        await _firestore.collection("users").doc(currentUid).update({
          "totalGamesPlayed": FieldValue.increment(1),
          "totalGamesLose": FieldValue.increment(1),
          "elo": myElo - (K * DP).round(),
        });
      }
    }
    UserSessionManager.fetchUserData();
  }
}
