class Room {
  //game room
  String _whitePlayerUid;
  String _blackPlayerUid;
  String _turn;
  String _status;
  final String _roomName;
  final String _roomId;

  Room({
    String whitePlayerUid = "",
    String blackPlayerUid = "",
    String turn = "",
    String status = "waiting",
    required String roomName,
    required String roomId,
  })  : _whitePlayerUid = whitePlayerUid,
        _blackPlayerUid = blackPlayerUid,
        _turn = turn,
        _status = status,
        _roomName = roomName,
        _roomId = roomId;
  //toMap
  Map<String, dynamic> toMap() {
    return {
      "whitePlayerUid": _whitePlayerUid,
      "blackPlayerUid": _blackPlayerUid,
      "turn": _turn,
      "status": _status,
      "roomName": _roomName,
      "roomId": _roomId,
    };
  }
  //fromMap
  factory Room.fromMap(Map<String, dynamic> data) {
    return Room(
      whitePlayerUid: data["whitePlayerUid"],
      blackPlayerUid: data["blackPlayerUid"],
      turn: data["turn"],
      status: data["status"],
      roomName: data["roomName"],
      roomId: data["roomId"],
    );
  }

  get whitePlayerUid => _whitePlayerUid;
  get blackPlayerUid => _blackPlayerUid;
  get turn => _turn;
  get status => _status;
  get roomName => _roomName;
  get roomId => _roomId;
}
