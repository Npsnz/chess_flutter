import 'package:chess_flutter/services/manager/firebase_firestore_manager.dart';
import 'package:chess_flutter/services/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';

class SearchRoomIdBar extends StatelessWidget {

  
  final TextEditingController _roomIdController = TextEditingController();
  final ValueNotifier<bool> _isSearching = ValueNotifier<bool>(false);
  String temp = "";
  List<Map<String, dynamic>> _searchedResults = [];
  SearchRoomIdBar({super.key});

  @override
  Widget build(BuildContext context) {
    _roomIdController.addListener(_onTyping);
    return CustomTextField(
        controller: _roomIdController, hintText: "Search RoomId");
  }

  Future<void> _onTyping() async {
    String roomId = _roomIdController.text;
    if (roomId == temp) return;
    _isSearching.value = true;

    _searchedResults =
        await FirebaseFirestoreManager().getRoomByRoomId(roomId);
    await Future.delayed(const Duration(seconds: 1));
    _isSearching.value = false;
    temp = roomId;
  }

  get isSearching => _isSearching;
  List<Map<String, dynamic>> get searchedResultRoomId => _searchedResults;
  TextEditingController get roomIdController => _roomIdController;
}