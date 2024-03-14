import 'package:chess_flutter/services/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SearchUsernameBar extends StatefulWidget {
  const SearchUsernameBar({super.key});

  @override
  State<SearchUsernameBar> createState() => _SearchUsernameBarState();
}

class _SearchUsernameBarState extends State<SearchUsernameBar> {
  final TextEditingController _usernameController = TextEditingController();
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _usernameController.addListener(_onTyping);
  }

  Future<void> _onTyping() async {
    String username = _usernameController.text;
    setState(() {
      _isSearching = true;
    });
    List<String> userUidList;
  }

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
        controller: _usernameController, hintText: "Search by Username");
  }
}
