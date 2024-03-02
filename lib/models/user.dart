class User {
  final String _username;
  int _totalGamesPlayed;
  int _totalGamesWin;
  int _totalGamesLose;

  User(
      {required String username,
      required int totalGamesPlayed,
      required int totalGamesWin,
      required int totalGamesLose})
      : _username = username,
        _totalGamesPlayed = totalGamesPlayed,
        _totalGamesLose = totalGamesLose,
        _totalGamesWin = totalGamesWin;

  Map<String, dynamic> toMap() {
    return {
      "username": _username,
      "totalGamesPlayed": _totalGamesPlayed,
      "totalGamesWin": _totalGamesWin,
      "totalGamesLose": _totalGamesLose,
    };
  }
}
