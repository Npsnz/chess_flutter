import 'package:chess_flutter/models/room.dart';
import 'package:flutter/material.dart';

class RoomProvider extends ChangeNotifier {
  String? _status;

  get status => _status;

  void setStatus(String status) {
    _status = status;
    notifyListeners();
  }
}
