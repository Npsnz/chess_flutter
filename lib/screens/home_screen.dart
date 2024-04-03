import 'package:chess_flutter/models/room.dart';
import 'package:chess_flutter/models/user.dart';
import 'package:chess_flutter/screens/game_screen.dart';
import 'package:chess_flutter/screens/login_screen.dart';
import 'package:chess_flutter/screens/set_username_screen.dart';
import 'package:chess_flutter/services/manager/firebase_firestore_manager.dart';
import 'package:chess_flutter/services/manager/firebase_storage_manager.dart';
import 'package:chess_flutter/services/manager/user_session_manager.dart';
import 'package:chess_flutter/services/method/show_snack_bar.dart';
import 'package:chess_flutter/services/widgets/custom_alert_dialog.dart';
import 'package:chess_flutter/services/widgets/custom_button.dart';
import 'package:chess_flutter/services/widgets/search_room_id_bar.dart';
import 'package:chess_flutter/services/widgets/search_username_bar.dart';
import 'package:chess_flutter/screens/create_game_screen.dart';
import 'package:chess_flutter/services/widgets/top_section.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';
import "package:image_picker/image_picker.dart";
import 'package:chess_flutter/services/widgets/custom_profile_image.dart';

class HomeScreen extends StatefulWidget {
  static String routeName = "/home";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int indexBottomNav = 0;
  List bottomNavPages = [];
  bool alreadyReadAllMessage = true;
  @override
  void initState() {
    super.initState();
    bottomNavPages = [
      const HomePage(),
      const FriendPage(),
      const MessagesPage(),
      const SettingsPage()
    ];
    final docRef = FirebaseFirestore.instance
        .collection("users")
        .doc(FirebaseAuth.instance.currentUser?.uid);
    docRef.snapshots().listen((snapshot) {
      if (snapshot.data()!["alreadyReadAllMessage"]) {
        setState(() {
          alreadyReadAllMessage = true;
        });
      } else {
        setState(() {
          alreadyReadAllMessage = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: bottomNavPages[indexBottomNav],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        items: [
          const BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: 'Home'),
          const BottomNavigationBarItem(
              icon: Icon(LucideIcons.users2), label: 'Friends'),
          BottomNavigationBarItem(
              icon: (alreadyReadAllMessage)
                  ? const Icon(LucideIcons.mail)
                  : const Badge(
                      backgroundColor: Colors.red,
                      child: Icon(LucideIcons.mail),
                    ),
              label: 'Massages'),
          const BottomNavigationBarItem(
              icon: Icon(LucideIcons.settings), label: 'Settings'),
        ],
        currentIndex: indexBottomNav,
        onTap: (value) => setState(() {
          ScaffoldMessenger.of(context).clearSnackBars();
          indexBottomNav = value;
          if (indexBottomNav == 2) {
            FirebaseFirestore.instance
                .collection("users")
                .doc(FirebaseAuth.instance.currentUser?.uid)
                .update({"alreadyReadAllMessage": true});
          }
        }),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> roomList = [];
  List<Map<String, dynamic>> searchedRoomList = [];
  late SearchRoomIdBar searchRoomIdBar;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    searchRoomIdBar = SearchRoomIdBar();
    final docRef = FirebaseFirestore.instance.collection("rooms");
    docRef.snapshots().listen((snapshot) {
      roomList = [];
      for (var room in snapshot.docs) {
        // no private type
        if (room.data()["roomType"] != "private") {
          roomList.add(room.data());
        }
      }
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(children: [
          const SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Image.asset(
              "assets/images/home_logo.png",
              height: 120,
            ),
          ),
          searchRoomIdBar,
          const SizedBox(
            height: 20,
          ),
          const Text(
            "Remaining Games",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(
            height: 20,
          ),
          ValueListenableBuilder<bool>(
            valueListenable: searchRoomIdBar.isSearching,
            builder: (context, isSearching, child) {
              if (isSearching) {
                return Expanded(
                    child: ListView(
                  padding: EdgeInsets.zero,
                  children: const [Center(child: CircularProgressIndicator())],
                ));
              }
              if (searchRoomIdBar.roomIdController.text.isEmpty) {
                if (roomList.isEmpty) {
                  return Expanded(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        Center(child: const Text("No remaining games.")),
                      ],
                    ),
                  );
                }
                return FutureBuilder(
                  future:
                      FirebaseFirestoreManager().fetchRoomListData(roomList),
                  builder:
                      (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                    if (snapshot.connectionState == ConnectionState.done) {
                      return remainingGameItemListColumn(roomList);
                    } else {
                      return const CircularProgressIndicator();
                    }
                  },
                );
              }
              searchedRoomList = searchRoomIdBar.searchedResultRoomId;
              if (searchedRoomList.isNotEmpty) {
                return remainingGameItemListColumn(searchedRoomList);
              }
              return Expanded(
                  child: ListView(
                padding: EdgeInsets.zero,
                children: const [Center(child: Text("no results found."))],
              ));
            },
          ),
          const SizedBox(
            height: 25,
          ),
          CustomButton(
            onTap: () {
              showDialog(
                  context: context,
                  builder: (context) =>
                      CreateGameAlertDialog(roomType: "public"));
            },
            text: "Create Game",
            radius: 14,
          )
        ]),
      ),
    );
  }

  Widget remainingGameItemListColumn(List<Map<String, dynamic>> roomList) {
    return Expanded(
      child: ListView.builder(
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return remainingGameItem(roomList[index]);
          },
          itemCount: roomList.length),
    );
  }

  Widget remainingGameItem(Map<String, dynamic> room) {
    String whitePlayerUsername = room["whitePlayerUsername"];
    String blackPlayerUsername = room["blackPlayerUsername"];
    String blackPlayerElo = room["blackPlayerElo"];
    String whitePlayerElo = room["whitePlayerElo"];
    Widget roomMatchStatus;
    if (room["status"] != "waiting") {
      roomMatchStatus = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  width: 10.0,
                  height: 10.0,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  )),
              Text(" $whitePlayerUsername ($whitePlayerElo)"),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  width: 10.0,
                  height: 10.0,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  )),
              Text(" $blackPlayerUsername ($blackPlayerElo)"),
            ],
          ),
        ],
      );
    } else if (whitePlayerUsername == "") {
      roomMatchStatus = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  width: 10.0,
                  height: 10.0,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  )),
              const Text(
                " Waiting for white player...",
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                ),
              )
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  width: 10.0,
                  height: 10.0,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  )),
              Text(" $blackPlayerUsername ($blackPlayerElo)"),
            ],
          ),
        ],
      );
    } else {
      roomMatchStatus = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  width: 10.0,
                  height: 10.0,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  )),
              Text(" $whitePlayerUsername ($whitePlayerElo)"),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  width: 10.0,
                  height: 10.0,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  )),
              const Text(
                " Waiting for black player...",
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                ),
              )
            ],
          ),
        ],
      );
    }
    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset(
                "assets/images/w_default_chessboard.png",
                scale: 3.75,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: IntrinsicWidth(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "${room["roomName"]}",
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(" (classic)",
                                style: TextStyle(
                                    fontSize: 15, color: Colors.white)),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        roomMatchStatus,
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          alignment: Alignment.center,
                          width: double.infinity,
                          height: 32,
                          decoration: BoxDecoration(
                            color: room["status"] == "waiting"
                                ? Color(0xffD6D9E7)
                                : Color(0xff777777),
                            borderRadius:
                                BorderRadius.circular(12), // Add this line
                          ),
                          child: GestureDetector(
                            onTap: () async {
                              try {
                                await UserSessionManager.joinRoom(
                                    room["roomId"]);
                                room = await FirebaseFirestoreManager()
                                    .fetchRoomData(room);
                                if (mounted) {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => GameScreen(
                                              room: Room.fromMap(room))));
                                }
                              } catch (e) {
                                if (mounted) {
                                  showSnackBar(
                                      context, "Room is not available.");
                                }
                              }
                            },
                            child: const Text(
                              textAlign: TextAlign.center,
                              "Join Room",
                              style: TextStyle(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        const Divider()
      ],
    );
  }
}

class FriendPage extends StatefulWidget {
  const FriendPage({super.key});

  @override
  State<FriendPage> createState() => _FriendPageState();
}

class _FriendPageState extends State<FriendPage> {
  late SearchUsernameBar searchUsernameBar;
  List<dynamic> friendUids = UserSessionManager.user.friends;
  List<dynamic> requestedFriendUids =
      UserSessionManager.user.friendRequestsSent;
  List<dynamic> searchedFriendUids = [];
  List<dynamic> searchedSuggestionUids = [];
  @override
  void initState() {
    super.initState();
    searchUsernameBar = SearchUsernameBar();

    final docRef = FirebaseFirestore.instance
        .collection("users")
        .doc(FirebaseAuth.instance.currentUser?.uid);
    docRef.snapshots().listen((snapshot) {
      if (friendUids != snapshot.data()!["friends"] ||
          requestedFriendUids != snapshot.data()!["friendRequestsSent"]) {
        setState(() {
          friendUids = snapshot.data()!["friends"];
          requestedFriendUids = snapshot.data()!["friendRequestsSent"];
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(children: [
          const SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Image.asset(
              "assets/images/friends_logo.png",
              height: 120,
              width: 280,
            ),
          ),
          searchUsernameBar,
          const SizedBox(
            height: 20,
          ),
          ValueListenableBuilder<bool>(
            valueListenable: searchUsernameBar.isSearching,
            builder: (context, isSearching, child) {
              if (isSearching) {
                return const CircularProgressIndicator();
              }
              if (searchUsernameBar.usernameController.text.isEmpty) {
                return FutureBuilder(
                    future: friendsSection(friendUids: friendUids),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        return snapshot.data as Widget;
                      } else {
                        return const CircularProgressIndicator();
                      }
                    });
              }
              var searchedResultUids = searchUsernameBar.searchedResultUids;
              searchedResultUids.remove(FirebaseAuth.instance.currentUser?.uid);
              if (searchedResultUids.isNotEmpty) {
                filterFriendsAndSuggestion(searchedResultUids);
                Future fSection = friendsSection(
                    friendUids: searchedFriendUids, isSearching: true);
                Future sSection = suggestionsSection(searchedSuggestionUids);
                return FutureBuilder(
                    future: Future.wait([fSection, sSection]),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        if (searchedSuggestionUids.isEmpty) {
                          return snapshot.data![0] as Widget;
                        }
                        return Expanded(
                            child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [snapshot.data![0], snapshot.data![1]],
                        ));
                      } else {
                        return const CircularProgressIndicator();
                      }
                    });
              }
              return const Text("No results found.");
            },
          ),
        ]),
      ),
    );
  }

  void filterFriendsAndSuggestion(List<dynamic> searchedResultUids) {
    searchedFriendUids = [];
    searchedSuggestionUids = [];
    for (var uid in searchedResultUids) {
      if (friendUids.contains(uid)) {
        searchedFriendUids.add(uid);
      } else {
        searchedSuggestionUids.add(uid);
      }
    }
  }

  Future<Widget> friendsSection(
      {required List<dynamic> friendUids, bool isSearching = false}) async {
    if (isSearching == false) {
      return Expanded(
        child: Column(
          children: [
            topSection("Friends", friendUids.length),
            const SizedBox(
              height: 20,
            ),
            await userListColumn(userUids: friendUids, type: "friend"),
          ],
        ),
      );
    }
    return Container(
      constraints:
          BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 5),
      child: Column(
        children: [
          topSection("Friends", friendUids.length),
          const SizedBox(
            height: 20,
          ),
          await userListColumn(userUids: friendUids, type: "friend"),
        ],
      ),
    );
  }

  Future<Widget> suggestionsSection(List<dynamic> suggestionUids) async {
    return Flexible(
      child: Column(
        children: [
          topSection("Suggestions", searchedSuggestionUids.length),
          const SizedBox(
            height: 20,
          ),
          await userListColumn(userUids: suggestionUids, type: "suggestion"),
        ],
      ),
    );
  }

  Future<Widget> userListColumn(
      {required List<dynamic> userUids, String type = "friend"}) async {
    List<Widget> userItems = [];
    if (userUids.isEmpty) {
      return const Text("No friends found.");
    }
    for (var userUid in userUids) {
      userItems.add(await userItem(uid: userUid, type: type));
      userItems.add(const Divider());
    }
    return Flexible(
      child: ListView(
        padding: EdgeInsets.zero,
        children: userItems,
      ),
    );
  }

  Future<Widget> userItem({required String uid, String type = "friend"}) async {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    Map<String, dynamic> friend =
        await FirebaseFirestoreManager().getUserByUid(uid);
    String username = friend["username"];
    String elo = friend["elo"].toString();
    Image profileImage = Image.network(friend["profileImagesUrl"]);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CustomProfileImage(
              image: profileImage,
              height: width / 6,
              width: width / 6,
            ),
            SizedBox(
              width: (width / 50),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  username,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(
                  height: height / 50,
                ),
                Row(
                  children: [
                    Image.asset(
                      "assets/images/elo_icon.png",
                      scale: 4,
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    Text(elo)
                  ],
                )
              ],
            ),
          ],
        ),
        Row(
          children: [
            actionButton(type, uid),
            if (type == "friend")
              IconButton(
                  onPressed: () {
                    showDialog(
                        context: context,
                        builder: (context) => ConfirmDeleteFriendAlertDialog(
                              uid: uid,
                            ));
                  },
                  icon: const Icon(Icons.delete))
          ],
        )
      ],
    );
  }

  Widget actionButton(String type, String uid) {
    if (type == "friend") {
      return TextButton(
        onPressed: () {
          showDialog(
              context: context,
              builder: (context) => CreateGameAlertDialog(
                    uid: uid,
                    roomType: "private",
                  ));
        },
        style: const ButtonStyle(
          backgroundColor: MaterialStatePropertyAll(Color(0xffD6D9E7)),
        ),
        child: const Padding(
          padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
          child: Text(
            "Match",
            style: TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17),
          ),
        ),
      );
    }
    if (requestedFriendUids.contains(uid)) {
      return TextButton(
        onPressed: null,
        style: ButtonStyle(
            backgroundColor: const MaterialStatePropertyAll(Color(0xffD6D9E7)),
            shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14))),
            minimumSize: const MaterialStatePropertyAll(Size(100, 45))),
        child: const Text(
          "Request Sent",
          style: TextStyle(
              fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black),
        ),
      );
    }
    return TextButton(
      onPressed: () async {
        await UserSessionManager.requestFriend(uid);
        setState(() {});
      },
      style: ButtonStyle(
          backgroundColor: const MaterialStatePropertyAll(Color(0xffD6D9E7)),
          shape: MaterialStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
          minimumSize: const MaterialStatePropertyAll(Size(100, 45))),
      child: const Text(
        "Add Friend",
        style: TextStyle(
            fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black),
      ),
    );
  }
}

class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  var messageList = [];
  var userInfoList = [];

  @override
  void initState() {
    super.initState();
    FirebaseFirestore.instance
        .collection("messages")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .collection("messageList")
        .snapshots()
        .listen((event) {
      setState(() {});
    });
  }

  Future<void> fetchData() async {
    messageList.clear();
    userInfoList.clear();
    var messages = await FirebaseFirestore.instance
        .collection("messages")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .collection("messageList")
        .get();
    for (var message in messages.docs) {
      messageList.add(message.data());
    }
    for (var message in messageList) {
      var user =
          await FirebaseFirestoreManager().getUserByUid(message["fromUid"]);
      userInfoList.add(user);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(children: [
          const SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Image.asset(
              "assets/images/messages_logo.png",
              height: 120,
              width: 280,
            ),
          ),
          FutureBuilder(
            future: fetchData(),
            builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                return Expanded(
                  child: Column(children: [
                    topSection("Messages", messageList.length),
                    const SizedBox(
                      height: 20,
                    ),
                    (messageList.isEmpty)
                        ? const Text("No messages found.")
                        : messageListColumn()
                  ]),
                );
              } else {
                return const CircularProgressIndicator();
              }
            },
          ),
        ]),
      ),
    );
  }

  Widget messageListColumn() {
    return Expanded(
        child: ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: messageList.length,
            itemBuilder: (context, index) => messageItem(
                  messageList[index],
                  userInfoList[index],
                )));
  }

  Widget messageItem(Map<String, dynamic> message, Map<String, dynamic> user) {
    double width = MediaQuery.of(context).size.width;
    String text = message["message"];
    String sinceDate = "1 day ago";

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomProfileImage(
                  image: Image.network(user["profileImagesUrl"]),
                  height: width / 6,
                  width: width / 6,
                ),
                const SizedBox(
                  width: 10,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user["username"],
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width / 2.5,
                      child: Text(
                        text,
                      ),
                    )
                  ],
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(sinceDate),
                Row(
                  children: text == "Friend request sent"
                      ? [
                          TextButton(
                            onPressed: () async {
                              await UserSessionManager.acceptFriend(
                                  message["fromUid"]);
                            },
                            style: ButtonStyle(
                                minimumSize: const MaterialStatePropertyAll(
                                    Size(35, 35)),
                                padding: const MaterialStatePropertyAll(
                                    EdgeInsets.fromLTRB(0, 0, 0, 0)),
                                backgroundColor: const MaterialStatePropertyAll(
                                    Color(0xff93DA86)),
                                shape: MaterialStatePropertyAll(
                                    RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(6)))),
                            child: const Icon(
                              LucideIcons.check,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          TextButton(
                              onPressed: () async {
                                await UserSessionManager.declineFriend(
                                    message["fromUid"]);
                              },
                              style: ButtonStyle(
                                  minimumSize: const MaterialStatePropertyAll(
                                      Size(35, 35)),
                                  padding: const MaterialStatePropertyAll(
                                      EdgeInsets.fromLTRB(1, 1, 1, 1)),
                                  backgroundColor:
                                      const MaterialStatePropertyAll(
                                          Color(0xffFF5A5A)),
                                  shape: MaterialStatePropertyAll(
                                      RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(6)))),
                              child: const Icon(
                                LucideIcons.x,
                                color: Colors.black,
                              ))
                        ]
                      : (text == "Match request")
                          ? [
                              TextButton(
                                onPressed: () async {
                                  await UserSessionManager.acceptMatch(context,
                                      message["fromUid"], message["type"]);
                                },
                                style: ButtonStyle(
                                    minimumSize: const MaterialStatePropertyAll(
                                        Size(35, 35)),
                                    padding: const MaterialStatePropertyAll(
                                        EdgeInsets.fromLTRB(0, 0, 0, 0)),
                                    backgroundColor:
                                        const MaterialStatePropertyAll(
                                            Color(0xff93DA86)),
                                    shape: MaterialStatePropertyAll(
                                        RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(6)))),
                                child: const Icon(
                                  LucideIcons.check,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              TextButton(
                                  onPressed: () async {
                                    await UserSessionManager.deleteMessage(
                                        message["fromUid"]);
                                  },
                                  style: ButtonStyle(
                                      minimumSize:
                                          const MaterialStatePropertyAll(
                                              Size(35, 35)),
                                      padding: const MaterialStatePropertyAll(
                                          EdgeInsets.fromLTRB(1, 1, 1, 1)),
                                      backgroundColor:
                                          const MaterialStatePropertyAll(
                                              Color(0xffFF5A5A)),
                                      shape: MaterialStatePropertyAll(
                                          RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(6)))),
                                  child: const Icon(
                                    LucideIcons.x,
                                    color: Colors.black,
                                  ))
                            ]
                          : [],
                )
              ],
            )
          ],
        ),
        const Divider()
      ],
    );
  }
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String profileImageUrl = UserSessionManager.user.profileImagesUrl;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    FirebaseFirestore.instance
        .collection("users")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .snapshots()
        .listen((event) {
      if (event.data()!["profileImagesUrl"] != profileImageUrl) {
        setState(() {
          profileImageUrl = event.data()!["profileImagesUrl"];
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              const SizedBox(
                height: 50,
              ),
              profileSection(),
              const Divider(),
              const SizedBox(
                height: 10,
              ),
              statisticSection(),
            ],
          ),
          TextButton(
            onPressed: () {
              showDialog(
                  context: context,
                  builder: (context) => const ConfirmLogoutAlertDialog());
            },
            style: ButtonStyle(
                backgroundColor:
                    const MaterialStatePropertyAll(Color(0xffD6D9E7)),
                shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14))),
                minimumSize: const MaterialStatePropertyAll(Size(500, 45))),
            child: const Text(
              "Logout",
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            ),
          )
        ],
      ),
    );
  }

  Widget profileSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CustomProfileImage(
          image: Image.network(profileImageUrl),
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                UserSessionManager.user.username,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 23),
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  Image.asset(
                    "assets/images/elo_icon.png",
                    scale: 4,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    UserSessionManager.user.elo.toString(),
                    style: const TextStyle(fontSize: 18),
                  )
                ],
              )
            ],
          ),
        ),
        TextButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => const EditProfileAlertDialog(),
            );
          },
          style: const ButtonStyle(
              backgroundColor: MaterialStatePropertyAll(Color(0xffD6D9E7))),
          child: const Padding(
            padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
            child: Text(
              "Edit",
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 17),
            ),
          ),
        )
      ],
    );
  }

  Widget statisticSection() {
    return Column(
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.barChart2,
              size: 40,
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              "Statistics",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            )
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                createStatisticItem(103 + 2, 160 + 3,
                    UserSessionManager.user.elo.toString(), "Highest Elo"),
                createStatisticItem(
                    103 + 2,
                    94 + 3,
                    UserSessionManager.user.totalGamesPlayed.toString(),
                    "Games"),
                createStatisticItem(103 + 2, 94 + 3,
                    UserSessionManager.user.totalGamesWin.toString(), "Wins")
              ],
            ),
            const SizedBox(
              height: 6,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                createStatisticItem(
                    103 + 2,
                    160 + 3,
                    UserSessionManager.user.totalGamesPlayed == 0
                        ? "0%"
                        : ((UserSessionManager.user.totalGamesWin /
                                        UserSessionManager
                                            .user.totalGamesPlayed) *
                                    100)
                                .toStringAsFixed(2) +
                            "%",
                    "Winrate"),
                createStatisticItem(103 + 2, 94 + 3,
                    UserSessionManager.user.totalGamesDraw.toString(), "Draws"),
                createStatisticItem(103 + 2, 94 + 3,
                    UserSessionManager.user.totalGamesLose.toString(), "Loses")
              ],
            ),
            const SizedBox(
              height: 20,
            )
          ],
        )
      ],
    );
  }

  Widget createStatisticItem(
      double height, double width, String data, String title) {
    return Container(
      decoration: BoxDecoration(
          color: const Color(0xff21252D),
          borderRadius: BorderRadius.circular(12)),
      height: height,
      width: width,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              data,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 16),
            )
          ],
        ),
      ),
    );
  }
}
