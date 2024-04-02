import 'package:chess_flutter/models/chess_piece.dart';
import 'package:chess_flutter/models/game_board.dart';
import 'package:chess_flutter/services/method/initializeBoard.dart';

class Room {
  //game room
  String _whitePlayerUid;
  String _blackPlayerUid;
  String _whitePlayerUsername;
  String _blackPlayerUsername;
  String _whitePlayerElo;
  String _blackPlayerElo;
  String _turn;
  String _status;
  Map<String, dynamic> _gameConditions;
  Map<String, dynamic> _gamePositions;
  final String _roomName;
  final String _roomId;
  final String _roomType;
  List<dynamic> _board;
  Map<String, dynamic> _whitePiecesTaken;
  Map<String, dynamic> _blackPiecesTaken;
  String _playerImgUrl1;
  String _playerImgUrl2;

  Room({
    String whitePlayerUid = "",
    String blackPlayerUid = "",
    String turn = "",
    String status = "waiting",
    String whitePlayerUsername = "",
    String blackPlayerUsername = "",
    String whitePlayerElo = "",
    String blackPlayerElo = "",
    Map<String, dynamic> gameConditions = const {
      'checkmate': false,
      'stalemate': false,
      'check': false,
      'capture': false,
      'castling': false,
      'promotion': false,
      'resign': false,
    },
    Map<String, dynamic> gamePositions = const {
      'recentPosition': [-1, -1, -1, -1],
      'checkPosition': [-1, -1],
    },
    Map<String, dynamic> whitePiecesTaken = const {
      'queen': 0,
      'rook': 0,
      'knight': 0,
      'bishop': 0,
      'pawn': 0,
    },
    Map<String, dynamic> blackPiecesTaken = const {
      'queen': 0,
      'rook': 0,
      'knight': 0,
      'bishop': 0,
      'pawn': 0,
    },
    required String roomName,
    required String roomId,
    required List<dynamic> board,
    required roomType,
    String playerImgUrl1 = "",
    String playerImgUrl2 = "",
  })  : _whitePlayerUid = whitePlayerUid,
        _blackPlayerUid = blackPlayerUid,
        _whitePlayerElo = whitePlayerElo,
        _blackPlayerElo = blackPlayerElo,
        _whitePlayerUsername = whitePlayerUsername,
        _blackPlayerUsername = blackPlayerUsername,
        _whitePiecesTaken = whitePiecesTaken,
        _blackPiecesTaken = blackPiecesTaken,
        _turn = turn,
        _status = status,
        _gameConditions = gameConditions,
        _gamePositions = gamePositions,
        _roomName = roomName,
        _roomId = roomId,
        _board = board,
        _roomType = roomType,
        _playerImgUrl1 = playerImgUrl1,
        _playerImgUrl2 = playerImgUrl2;
  //toMap
  Map<String, dynamic> toMap() {
    return {
      "whitePlayerUid": _whitePlayerUid,
      "blackPlayerUid": _blackPlayerUid,
      "whitePlayerUsername": _whitePlayerUsername,
      "blackPlayerUsername": _blackPlayerUsername,
      "whitePlayerElo": _whitePlayerElo,
      "blackPlayerElo": _blackPlayerElo,
      "whitePiecesTaken": _whitePiecesTaken,
      "blackPiecesTaken": _blackPiecesTaken,
      "turn": _turn,
      "status": _status,
      "gameConditions": _gameConditions,
      "gamePositions": _gamePositions,
      "roomName": _roomName,
      "roomId": _roomId,
      "board": board,
      "roomType": _roomType,
      "playerImgUrl1": _playerImgUrl1,
      "playerImgUrl2": _playerImgUrl2,
    };
  }

  //fromMap
  factory Room.fromMap(Map<String, dynamic> data) {
    return Room(
      whitePlayerUid: data["whitePlayerUid"],
      blackPlayerUid: data["blackPlayerUid"],
      whitePlayerElo: data["whitePlayerElo"],
      blackPlayerElo: data["blackPlayerElo"],
      turn: data["turn"],
      status: data["status"],
      gameConditions: data["gameConditions"],
      gamePositions: data["gamePositions"],
      roomName: data["roomName"],
      roomId: data["roomId"],
      board: data["board"],
      whitePlayerUsername: data["whitePlayerUsername"],
      blackPlayerUsername: data["blackPlayerUsername"],
      whitePiecesTaken: data["whitePiecesTaken"],
      blackPiecesTaken: data["blackPiecesTaken"],
      roomType: data["roomType"],
      playerImgUrl1: data["playerImgUrl1"],
      playerImgUrl2: data["playerImgUrl2"],
    );
  }

  get whitePlayerUid => _whitePlayerUid;
  get blackPlayerUid => _blackPlayerUid;
  get whitePlayerUsername => _whitePlayerUsername;
  get blackPlayerUsername => _blackPlayerUsername;
  get whitePiecesTaken => _whitePiecesTaken;
  get blackPiecesTaken => _blackPiecesTaken;
  get turn => _turn;
  get status => _status;
  get gameConditions => _gameConditions;
  get gamePositions => _gamePositions;
  get roomName => _roomName;
  get roomId => _roomId;
  get board => _board;
  get roomType => _roomType;
  get whitePlayerElo => _whitePlayerElo;
  get blackPlayerElo => _blackPlayerElo;
  get playerImgUrl1 => _playerImgUrl1;
  get playerImgUrl2 => _playerImgUrl2;
  set turn(dynamic turn) => _turn = turn;
}
