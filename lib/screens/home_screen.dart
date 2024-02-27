import 'package:chess_flutter/services/style/color.dart';
import 'package:chess_flutter/services/widgets/search_bar_widget.dart';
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
    bottomNavPages = [const HomePage(), const FriendPage(), const MessagesPage(), const SettingsPage()];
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
        child: Column(children: [const SizedBox(height: 100,), SearchBarWidget().searchRoomWidget()],),
      ),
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
    return const Scaffold(body: Text("เพื่อน", style: TextStyle(fontSize: 100),),);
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