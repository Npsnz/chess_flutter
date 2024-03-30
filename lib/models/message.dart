import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  final String type;
  final String fromUid;
  final String message;
  final Timestamp timestamp;
  Message(
      {required this.type,
      required this.fromUid,
      required this.message,
      required this.timestamp});

  factory Message.fromMap(Map<String, dynamic> data) {
    return Message(
        type: data["type"],
        fromUid: data["fromUid"],
        message: data["message"],
        timestamp: data["timestamp"]);
  }

  Map<String, dynamic> toMap() {
    return {
      "type": type,
      "fromUid": fromUid,
      "message": message,
      "timestamp": timestamp,
    };
  }
}