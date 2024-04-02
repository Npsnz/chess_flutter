import 'package:chess_flutter/models/chess_piece.dart';
import 'package:chess_flutter/models/game_board.dart';
import 'package:chess_flutter/services/method/initializeBoard.dart';

class Room {
  //game room
  String _whitePlayerUid;
  String _blackPlayerUid;
  String _whitePlayerUsername;
  String _blackPlayerUsername;
  String _turn;
  String _status;
  List<dynamic> _gameCondition;
  List<dynamic> _recentPosition;
  final String _roomName;
  final String _roomId;
  final String _roomType;
  List<dynamic> _board;

  Room({
    String whitePlayerUid = "",
    String blackPlayerUid = "",
    String turn = "",
    String status = "waiting",
    String whitePlayerUsername = "",
    String blackPlayerUsername = "",
    List<dynamic> gameCondition = const [false, false],
    List<dynamic> recentPosition = const [-1, -1, -1, -1],
    required String roomName,
    required String roomId,
    required List<dynamic> board,
    required roomType,
  })  : _whitePlayerUid = whitePlayerUid,
        _blackPlayerUid = blackPlayerUid,
        _whitePlayerUsername = whitePlayerUsername,
        _blackPlayerUsername = blackPlayerUsername,
        _turn = turn,
        _status = status,
        _gameCondition = gameCondition,
        _recentPosition = recentPosition,
        _roomName = roomName,
        _roomId = roomId,
        _board = board,
        _roomType = roomType;
  //toMap
  Map<String, dynamic> toMap() {
    return {
      "whitePlayerUid": _whitePlayerUid,
      "blackPlayerUid": _blackPlayerUid,
      "whitePlayerUsername": _whitePlayerUsername,
      "blackPlayerUsername": _blackPlayerUsername,
      "turn": _turn,
      "status": _status,
      "gameCondition": _gameCondition,
      "recentPosition": _recentPosition,
      "roomName": _roomName,
      "roomId": _roomId,
      "board": board,
      "roomType": _roomType,
    };
  }

  //fromMap
  factory Room.fromMap(Map<String, dynamic> data) {
    return Room(
      whitePlayerUid: data["whitePlayerUid"],
      blackPlayerUid: data["blackPlayerUid"],
      turn: data["turn"],
      status: data["status"],
      gameCondition: data["gameCondition"],
      recentPosition: data["recentPosition"],
      roomName: data["roomName"],
      roomId: data["roomId"],
      board: data["board"],
      whitePlayerUsername: data["whitePlayerUsername"],
      blackPlayerUsername: data["blackPlayerUsername"],
      roomType: data["roomType"],
    );
  }

  get whitePlayerUid => _whitePlayerUid;
  get blackPlayerUid => _blackPlayerUid;
  get whitePlayerUsername => _whitePlayerUsername;
  get blackPlayerUsername => _blackPlayerUsername;
  get turn => _turn;
  get status => _status;
  get gameCondition => _gameCondition;
  get recentPosition => _recentPosition;
  get roomName => _roomName;
  get roomId => _roomId;
  get board => _board;
  get roomType => _roomType;
  set turn(dynamic turn) => _turn = turn;
}
