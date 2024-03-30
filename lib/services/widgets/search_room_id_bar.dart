import 'package:chess_flutter/services/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SearchRoomIdBar extends StatefulWidget {
  const SearchRoomIdBar({super.key});

  @override
  State<SearchRoomIdBar> createState() => _SearchRoomIdBarState();
}

class _SearchRoomIdBarState extends State<SearchRoomIdBar> {
  final TextEditingController _usernameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
        controller: _usernameController, hintText: "Search by RoomID");
  }
}
