import 'package:chess_flutter/services/style/color.dart';
import 'package:chess_flutter/services/widgets/custom_button.dart';
import 'package:chess_flutter/services/widgets/search_bar.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class HomeScreen extends StatefulWidget {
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
    return Scaffold(
      body: Center(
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
            CustomButton(onTap: () {}, text: "Create Game")
          ]),
        ),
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
                      fixedSize: MaterialStatePropertyAll(Size(80, 20))),
                  child: const Text(
                    "Join",
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17),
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
                      fixedSize: MaterialStatePropertyAll(Size(80, 20))),
                  child: const Text(
                    "Watch",
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17),
                  ),
                )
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
    return const Scaffold(
      body: Text(
        "เพื่อน",
        style: TextStyle(fontSize: 100),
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
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
