import 'package:chess_flutter/services/manager/firebase_firestore_manager.dart';
import 'package:chess_flutter/services/widgets/custom_textfield.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class SearchUsernameBar extends StatelessWidget {
  final TextEditingController _usernameController = TextEditingController();
  final ValueNotifier<bool> _isSearching = ValueNotifier<bool>(false);
  String temp = "";
  List<dynamic> _searchedResults = [];
  SearchUsernameBar({super.key});

  @override
  Widget build(BuildContext context) {
    _usernameController.addListener(_onTyping);
    return CustomTextField(
        controller: _usernameController, hintText: "Search Username");
  }

  Future<void> _onTyping() async {
    String username = _usernameController.text;
    if (username == temp) return;
    _isSearching.value = true;

    _searchedResults =
        await FirebaseFirestoreManager().getUserbyUsername(username);
    await Future.delayed(const Duration(seconds: 1));
    _isSearching.value = false;
    temp = username;
  }

  get isSearching => _isSearching;
  List<dynamic> get searchedResultUids => _searchedResults;
  TextEditingController get usernameController => _usernameController;
}
