import 'package:chess_flutter/models/chess_piece.dart';
import 'package:chess_flutter/models/message.dart';
import 'package:chess_flutter/models/room.dart';
import 'package:chess_flutter/models/user.dart';
import 'package:chess_flutter/screens/game_screen.dart';
import 'package:chess_flutter/services/manager/firebase_firestore_manager.dart';
import 'package:chess_flutter/services/method/generate_code.dart';
import 'package:chess_flutter/services/method/hash_board.dart';
import 'package:chess_flutter/services/method/initializeBoard.dart';
import 'package:chess_flutter/services/method/show_snack_bar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class UserSessionManager {
  static User?
      _user/*= User(
      username: "JIMMY",
      totalGamesPlayed: 0,
      totalGamesWin: 0,
      totalGamesLose: 0,
      elo: 400,
      totalGamesDraw: 0,
      friends: [],
      profileImagesUrl:
          "https://firebasestorage.googleapis.com/v0/b/chess-flutter-b0941.appspot.com/o/images%2Fprofile-images%2Fdefault-profile-image.jpg?alt=media&token=7414b7e3-baf4-4bb1-810c-29b83afcf248")*/
      ;

  static Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    _user = null;
  }

  static Future<void> changeProfileImage(String url) async {
    await FirebaseFirestore.instance
        .collection("users")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .update({"profileImagesUrl": url});
    await fetchUserData();
  }

  static Future<void> changeUsername(String username) async {
    await FirebaseFirestore.instance
        .collection("users")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .update({"username": username});
    await fetchUserData();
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
    } on FirebaseAuthException {
      rethrow;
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
            friends: <dynamic>[],
            friendRequestsSent: <dynamic>[],
            profileImagesUrl:
                "https://firebasestorage.googleapis.com/v0/b/chess-flutter-b0941.appspot.com/o/images%2Fprofile-images%2Fdefault-profile-image.jpg?alt=media&token=7414b7e3-baf4-4bb1-810c-29b83afcf248");
        var db = FirebaseFirestore.instance;
        var userMap = _user!.toMap();
        userMap["alreadyReadAllMessage"] = true;
        db.collection("users").doc(uid).set(userMap);
      }
    } on FirebaseAuthException {
      rethrow;
    }
  }

  static Future<void> fetchUserData() async {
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

  static Future<void> sendMessage(Message message, String toUid) async {
    await FirebaseFirestore.instance
        .collection("messages")
        .doc(toUid)
        .collection("messageList")
        .add(message.toMap());
    await FirebaseFirestoreManager().notifyUser(toUid);
  }

  //กดปุ่มเพิ่มเพื่อน
  static Future<void> requestFriend(String uid) async {
    //TODO: implement addFriend
    //send friend request to user
    Message message = Message(
        type: "add friend",
        fromUid: FirebaseAuth.instance.currentUser!.uid,
        message: "Friend request sent",
        timestamp: Timestamp.now());
    await sendMessage(message, uid);
    //add user to friend request sent list
    await FirebaseFirestore.instance
        .collection("users")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .update({
      "friendRequestsSent": FieldValue.arrayUnion([uid])
    });
    fetchUserData();
    //notify user that friend request sent
  }

  //กดปุ่มรับเพื่อน
  static Future<void> acceptFriend(String uid) async {
    //TODO: implement acceptFriend
    //add friend to user's friend list
    FirebaseFirestore.instance
        .collection("users")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .update({
      "friends": FieldValue.arrayUnion([uid])
    });
    await fetchUserData();
    //update friend list of the other user
    await FirebaseFirestore.instance.collection("users").doc(uid).update({
      "friends": FieldValue.arrayUnion([FirebaseAuth.instance.currentUser?.uid])
    });
    //delete friend request
    await FirebaseFirestore.instance.collection("users").doc(uid).update({
      "friendRequestsSent":
          FieldValue.arrayRemove([FirebaseAuth.instance.currentUser?.uid])
    });
    //delete message
    await deleteMessage(uid);
  }

  static Future<void> declineFriend(String fromUid) async {
    //delete friend request
    await FirebaseFirestore.instance.collection("users").doc(fromUid).update({
      "friendRequestsSent":
          FieldValue.arrayRemove([FirebaseAuth.instance.currentUser?.uid])
    });
    //delete message
    await deleteMessage(fromUid);
  }

  static Future<void> deleteMessage(String fromUid) async {
    await FirebaseFirestore.instance
        .collection("messages")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .collection("messageList")
        .where("fromUid", isEqualTo: fromUid)
        .get()
        .then((value) {
      for (var element in value.docs) {
        element.reference.delete();
      }
    });
  }

  // remove friends method
  static Future<void> removeFriend(String uid) async {
    // remove friend from user's friend list
    FirebaseFirestore.instance
        .collection("users")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .update({
      "friends": FieldValue.arrayRemove([uid])
    });
    await fetchUserData();

    // remove user from friend's friend list
    await FirebaseFirestore.instance.collection("users").doc(uid).update({
      "friends":
          FieldValue.arrayRemove([FirebaseAuth.instance.currentUser?.uid])
    });
  }

  static Future<Room> createRoom(bool isWhitePlayer, String roomType) async {
    Room room;
    String roomId = generateSixDigitNumber();
    String roomName = "Room $roomId";
    String userUid = FirebaseAuth.instance.currentUser!.uid;
    List<List<ChessPiece?>> board = initializeBoard();
    List<dynamic> boardString = hashBoardToString(board, [-1, -1]);
    int userElo = _user!.elo;

    var docRef = FirebaseFirestore.instance.collection("rooms").doc(roomId);
    if (isWhitePlayer) {
      room = Room(
          roomName: roomName,
          whitePlayerUid: userUid,
          whitePlayerUsername: _user!.username,
          turn: userUid,
          roomId: roomId,
          board: boardString,
          roomType: roomType,
          whitePlayerElo: userElo.toString(),
          playerImgUrl2: _user!.profileImagesUrl);
    } else {
      room = Room(
          roomName: roomName,
          blackPlayerUid: userUid,
          blackPlayerUsername: _user!.username,
          roomId: roomId,
          board: boardString,
          roomType: roomType,
          blackPlayerElo: userElo.toString(),
          playerImgUrl1: _user!.profileImagesUrl);
    }
    await docRef.set(room.toMap());
    return room;
  }

  static Future<void> joinRoom(roomId) async {
    var room =
        await FirebaseFirestore.instance.collection("rooms").doc(roomId).get();
    if (room.exists) {
      var data = room.data();
      if (data!["status"] != "waiting") {
        throw Exception("Room is not available");
      }
      if (data["whitePlayerUid"] == "") {
        await FirebaseFirestore.instance
            .collection("rooms")
            .doc(roomId)
            .update({
          "whitePlayerUid": FirebaseAuth.instance.currentUser!.uid,
          "whitePlayerUsername": _user!.username,
          "turn": FirebaseAuth.instance.currentUser!.uid,
          "status": "playing",
          "whitePlayerElo": _user!.elo.toString(),
          "playerImgUrl2": _user!.profileImagesUrl
        });
      } else if (data["blackPlayerUid"] == "") {
        await FirebaseFirestore.instance
            .collection("rooms")
            .doc(roomId)
            .update({
          "blackPlayerUid": FirebaseAuth.instance.currentUser!.uid,
          "blackPlayerUsername": _user!.username,
          "status": "playing",
          "blackPlayerElo": _user!.elo.toString(),
          "playerImgUrl1": _user!.profileImagesUrl
        });
      }
    }
  }

  static Future<void> deleteRoom(String roomId) async {
    await Future.delayed(Duration(seconds: 10));
    await FirebaseFirestore.instance.collection("rooms").doc(roomId).delete();
  }

  static Future<void> requestMatch(String uid, String type) async {
    //TODO: implement requestMatch
    //send message match request to user
    Message message = Message(
        type: type,
        fromUid: FirebaseAuth.instance.currentUser!.uid,
        message: "Match request",
        timestamp: Timestamp.now());
    await sendMessage(message, uid);
  }

  static Future<void> acceptMatch(
      BuildContext context, String uid, String roomId) async {
    try {
      Room room = Room.fromMap((await FirebaseFirestore.instance
              .collection("rooms")
              .doc(roomId)
              .get())
          .data()!);
      await joinRoom(roomId);
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => GameScreen(room: room)));
    } catch (e) {
      showSnackBar(context, "Room is not available");
    }

    //delete message
    await deleteMessage(uid);
  }

  static get user => _user;
}
