import 'dart:html';

import 'package:chess_flutter/models/user.dart';
import 'package:chess_flutter/screens/login_screen.dart';
import 'package:chess_flutter/services/widgets/custom_button.dart';
import 'package:chess_flutter/services/widgets/search_bar.dart';
import 'package:chess_flutter/screens/create_game_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class HomeScreen extends StatefulWidget {
  static String routeName = "/home";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int indexBottomNav = 0;
  List bottomNavPages = [];
  @override
  void initState() {
    super.initState();
    bottomNavPages = [
      const HomePage(),
      const FriendPage(),
      const MessagesPage(),
      const SettingsPage()
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: bottomNavPages[indexBottomNav],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(LucideIcons.users2), label: 'Friends'),
          BottomNavigationBarItem(
              icon: Icon(LucideIcons.mail), label: 'Massages'),
          BottomNavigationBarItem(
              icon: Icon(LucideIcons.settings), label: 'Settings'),
        ],
        currentIndex: indexBottomNav,
        onTap: (value) => setState(() {
          indexBottomNav = value;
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
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(children: [
          const SizedBox(
            height: 130,
          ),
          CustomSearchBar.searchRoomWidget(),
          const SizedBox(
            height: 20,
          ),
          const Text(
            "Remaining Game",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(
            height: 20,
          ),
          remainingGameItemListColumn(),
          const SizedBox(
            height: 25,
          ),
          CustomButton(
            onTap: () {
              Navigator.pushNamed(context, CreateRoomScreen.routeName);
            },
            text: "Create Game",
            radius: 14,
          )
        ]),
      ),
    );
  }

  Widget remainingGameItemListColumn() {
    return SizedBox(
      height: 510,
      width: 370,
      child: ListView(
        children: [
          remainingGameItem(),
          const Divider(),
          remainingGameItem(),
          const Divider(),
          remainingGameItem(),
          const Divider(),
          remainingGameItem(),
          const Divider(),
        ],
      ),
    );
  }

  Widget remainingGameItem() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Image.asset(
          "assets/images/w_default_chessboard.png",
          scale: 3.75,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Room 404",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("Martin (1800) vs Jessica (1600)"),
            const Text("Classic | 10 minutes"),
            const Text("3 Spectators"),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                TextButton(
                  onPressed: () {},
                  style: const ButtonStyle(
                      backgroundColor:
                          MaterialStatePropertyAll(Color(0xffD6D9E7)),
                      minimumSize: MaterialStatePropertyAll(Size(0, 0))),
                  child: const Padding(
                    padding: EdgeInsets.fromLTRB(10, 2, 10, 2),
                    child: Text(
                      "Join",
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 17),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                TextButton(
                  onPressed: () {},
                  style: const ButtonStyle(
                      backgroundColor:
                          MaterialStatePropertyAll(Color(0xffD6D9E7)),
                      minimumSize: MaterialStatePropertyAll(Size(0, 0))),
                  child: const Padding(
                    padding: EdgeInsets.fromLTRB(5, 2, 5, 2),
                    child: Text(
                      "Watch",
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 17),
                    ),
                  ),
                ),
              ],
            ),
          ],
        )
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
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(children: [
          const SizedBox(
            height: 130,
          ),
          CustomSearchBar.searchUserNameWidget(),
          const SizedBox(
            height: 20,
          ),
          Row(
            children: [
              const Text(
                "Friends",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(
                width: 10,
              ),
              Container(
                decoration: BoxDecoration(
                    color: const Color(0xffBFC2CF),
                    borderRadius: BorderRadius.circular(8)),
                child: const Padding(
                  padding: EdgeInsets.fromLTRB(8, 2, 8, 2),
                  child: Text(
                    "3",
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          friendListColumn()
        ]),
      ),
    );
  }

  Widget friendListColumn() {
    return Expanded(
      child: ListView(
        children: [
          friendItem("Nelson", 1300),
          const Divider(),
          friendItem("Aron", 1100),
          const Divider(),
          friendItem("Elani", 900),
          const Divider(),
        ],
      ),
    );
  }

  Widget friendItem(String name, int elo) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          "assets/images/$name.png",
          scale: 4,
        ),
        const SizedBox(
          width: 10,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(
              height: 15,
            ),
            SizedBox(
              width: 155,
              child: Row(
                children: [
                  Image.asset(
                    "assets/images/elo_icon.png",
                    scale: 4,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(elo.toString())
                ],
              ),
            )
          ],
        ),
        TextButton(
          onPressed: () {},
          style: const ButtonStyle(
            backgroundColor: MaterialStatePropertyAll(Color(0xffD6D9E7)),
          ),
          child: const Padding(
            padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
            child: Text(
              "Match",
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 17),
            ),
          ),
        ),
        TextButton(
            onPressed: () {},
            style: const ButtonStyle(
                padding:
                    MaterialStatePropertyAll(EdgeInsets.fromLTRB(15, 0, 0, 0)),
                minimumSize: MaterialStatePropertyAll(Size(0, 0))),
            child: const Icon(
              Icons.more_vert,
              color: Colors.white,
            ))
      ],
    );
  }
}

class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(children: [
          const SizedBox(
            height: 130,
          ),
          CustomSearchBar.searchUserNameWidget(),
          const SizedBox(
            height: 20,
          ),
          Row(
            children: [
              const Text(
                "Messages",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(
                width: 10,
              ),
              Container(
                decoration: BoxDecoration(
                    color: const Color(0xffBFC2CF),
                    borderRadius: BorderRadius.circular(8)),
                child: const Padding(
                  padding: EdgeInsets.fromLTRB(8, 2, 8, 2),
                  child: Text(
                    "3",
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          messageListColumn()
        ]),
      ),
    );
  }

  Widget messageListColumn() {
    return Expanded(
      child: Column(
        children: [
          messageItem("Nelson", "I want to compete with you.", "Today"),
          const Divider(),
          messageItem(
              "Nelson", "You and Nelson become a friends!", "4 days ago"),
          const Divider(),
          messageItem(
              "Nelson", "Nelson invite you to be friends.", "4 days ago")
        ],
      ),
    );
  }

  Widget messageItem(String name, String text, String sinceDate) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          "assets/images/$name.png",
          scale: 4,
        ),
        const SizedBox(
          width: 10,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(
              height: 15,
            ),
            SizedBox(
              width: 205,
              child: Text(text),
            )
          ],
        ),
        Expanded(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(sinceDate),
            const SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: text == "I want to compete with you."
                  ? [
                      TextButton(
                        onPressed: () {},
                        style: ButtonStyle(
                            minimumSize:
                                const MaterialStatePropertyAll(Size(35, 35)),
                            padding: const MaterialStatePropertyAll(
                                EdgeInsets.fromLTRB(0, 0, 0, 0)),
                            backgroundColor: const MaterialStatePropertyAll(
                                Color(0xff93DA86)),
                            shape: MaterialStatePropertyAll(
                                RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6)))),
                        child: const Icon(
                          LucideIcons.check,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      TextButton(
                          onPressed: () {},
                          style: ButtonStyle(
                              minimumSize:
                                  const MaterialStatePropertyAll(Size(35, 35)),
                              padding: const MaterialStatePropertyAll(
                                  EdgeInsets.fromLTRB(1, 1, 1, 1)),
                              backgroundColor: const MaterialStatePropertyAll(
                                  Color(0xffFF5A5A)),
                              shape: MaterialStatePropertyAll(
                                  RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6)))),
                          child: const Icon(
                            LucideIcons.x,
                            color: Colors.black,
                          ))
                    ]
                  : [],
            )
          ],
        ))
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
  late User user;
  Future<void> getUserData() async {
    await FirebaseFirestore.instance
        .collection("users")
        .doc(FirebaseAuth.instance.currentUser?.uid)
        .get()
        .then((value) {
      user = User.fromMap(value.data() as Map<String, dynamic>);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(
            height: 30,
          ),
          profileSection(),
          const Divider(),
          const SizedBox(
            height: 10,
          ),
          statisticSection(),
          TextButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, LoginScreen.routeName);
              }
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
    return FutureBuilder(
      future: getUserData(),
      builder: (context, snapshot) { 
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/Martin.png",
                scale: 4,
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.username,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 24),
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
                          user.elo.toString(),
                          style: const TextStyle(fontSize: 18),
                        )
                      ],
                    )
                  ],
                ),
              ),
              TextButton(
                onPressed: () {},
                style: const ButtonStyle(
                    backgroundColor:
                        MaterialStatePropertyAll(Color(0xffD6D9E7))),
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
       },
    );
  }

  Widget statisticSection() {
    return FutureBuilder(
      future: getUserData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else {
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
                      createStatisticItem(
                          103 + 2, 160 + 3, user.elo.toString(), "Highest Elo"),
                      createStatisticItem(103 + 2, 94 + 3,
                          user.totalGamesPlayed.toString(), "Games"),
                      createStatisticItem(103 + 2, 94 + 3,
                          user.totalGamesWin.toString(), "Wins")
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
                          user.totalGamesPlayed == 0
                              ? "0%"
                              : ((user.totalGamesWin / user.totalGamesPlayed) *
                                          100)
                                      .toStringAsFixed(2) +
                                  "%",
                          "Winrate"),
                      createStatisticItem(103 + 2, 94 + 3,
                          user.totalGamesDraw.toString(), "Draws"),
                      createStatisticItem(103 + 2, 94 + 3,
                          user.totalGamesLose.toString(), "Loses")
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
      },
    );
  }

  Widget createStatisticItem(
      double height, double width, String data, String title) {
    return Container(
      decoration: BoxDecoration(
          color: Color(0xff21252D), borderRadius: BorderRadius.circular(12)),
      height: height,
      width: width,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              data,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            Text(
              title,
              style: TextStyle(fontSize: 16),
            )
          ],
        ),
      ),
    );
  }
}
