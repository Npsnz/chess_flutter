class User {
  final String _username;
  int _totalGamesPlayed;
  int _totalGamesWin;
  int _totalGamesLose;
  int _elo;
  int _totalGamesDraw;

  User(
      {required String username,
      required int totalGamesPlayed,
      required int totalGamesWin,
      required int totalGamesLose
      ,required int elo
      ,required int totalGamesDraw})
      : _username = username,
        _totalGamesPlayed = totalGamesPlayed,
        _totalGamesLose = totalGamesLose,
        _totalGamesWin = totalGamesWin,
        _elo = elo,
        _totalGamesDraw = totalGamesDraw;
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
        username: map["username"],
        totalGamesPlayed: map["totalGamesPlayed"],
        totalGamesWin: map["totalGamesWin"],
        totalGamesLose: map["totalGamesLose"],
        elo: map["elo"]
        ,totalGamesDraw: map["totalGamesDraw"]);
  }
  Map<String, dynamic> toMap() {
    return {
      "username": _username,
      "totalGamesPlayed": _totalGamesPlayed,
      "totalGamesWin": _totalGamesWin,
      "totalGamesLose": _totalGamesLose,
      "elo": _elo,
      "totalGamesDraw": _totalGamesDraw
    };
  }
  get username => _username;
  get totalGamesPlayed => _totalGamesPlayed;
  get totalGamesWin => _totalGamesWin;
  get totalGamesLose => _totalGamesLose;
  get elo => _elo;
  get totalGamesDraw => _totalGamesDraw;

}
