class User {
  String _username;
  int _totalGamesPlayed;
  int _totalGamesWin;
  int _totalGamesLose;
  int _elo;
  int _totalGamesDraw;
  List<dynamic> _friends;
  List<dynamic> _friendRequestsSent;
  String _profileImagesUrl;

  User(
      {required String username,
      required int totalGamesPlayed,
      required int totalGamesWin,
      required int totalGamesLose,
      required int elo,
      required int totalGamesDraw,
      required List<dynamic> friends,
      required List<dynamic> friendRequestsSent,
      required String profileImagesUrl})
      : _username = username,
        _totalGamesPlayed = totalGamesPlayed,
        _totalGamesLose = totalGamesLose,
        _totalGamesWin = totalGamesWin,
        _elo = elo,
        _totalGamesDraw = totalGamesDraw,
        _friends = friends,
        _friendRequestsSent = friendRequestsSent,
        _profileImagesUrl = profileImagesUrl;
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
        username: map["username"],
        totalGamesPlayed: map["totalGamesPlayed"],
        totalGamesWin: map["totalGamesWin"],
        totalGamesLose: map["totalGamesLose"],
        elo: map["elo"],
        totalGamesDraw: map["totalGamesDraw"],
        friends: map["friends"],
        friendRequestsSent: map["friendRequestsSent"],
        profileImagesUrl: map["profileImagesUrl"]);
  }
  Map<String, dynamic> toMap() {
    return {
      "username": _username,
      "totalGamesPlayed": _totalGamesPlayed,
      "totalGamesWin": _totalGamesWin,
      "totalGamesLose": _totalGamesLose,
      "elo": _elo,
      "totalGamesDraw": _totalGamesDraw,
      "friends": _friends,
      "friendRequestsSent": _friendRequestsSent,
      "profileImagesUrl": _profileImagesUrl
    };
  }

  Map<String, dynamic> getUserInfos() {
    return {
      "username": _username,
      "totalGamesPlayed": _totalGamesPlayed,
      "totalGamesWin": _totalGamesWin,
      "totalGamesLose": _totalGamesLose,
      "elo": _elo,
      "totalGamesDraw": _totalGamesDraw,
    };
  }

  void setProfileImageUrl(String url) {
    _profileImagesUrl = url;
  }

  void setUsername(String username) {
    _username = username;
  }

  get username => _username;
  get totalGamesPlayed => _totalGamesPlayed;
  get totalGamesWin => _totalGamesWin;
  get totalGamesLose => _totalGamesLose;
  get elo => _elo;
  get totalGamesDraw => _totalGamesDraw;
  get friends => _friends;
  get profileImagesUrl => _profileImagesUrl;
  get friendRequestsSent => _friendRequestsSent;
}
