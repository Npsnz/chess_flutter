class Room {
  //game room
  String _whitePlayerUid;
  String _blackPlayerUid;
  String _turn;
  String _status;
  final String _roomName;

  Room({
    String whitePlayerUid = "",
    String blackPlayerUid = "",
    String turn = "",
    String status = "waiting",
    required String roomName,
  })  : _whitePlayerUid = whitePlayerUid,
        _blackPlayerUid = blackPlayerUid,
        _turn = turn,
        _status = status,
        _roomName = roomName;
  //toMap
  Map<String, dynamic> toMap() {
    return {
      "whitePlayerUid": _whitePlayerUid,
      "blackPlayerUid": _blackPlayerUid,
      "turn": _turn,
      "status": _status,
      "roomName": _roomName,
    };
  }

  get whitePlayerUid => _whitePlayerUid;
  get blackPlayerUid => _blackPlayerUid;
  get turn => _turn;
  get status => _status;
  get roomName => _roomName;
}
