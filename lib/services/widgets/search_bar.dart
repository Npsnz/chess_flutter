import 'package:chess_flutter/services/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  final String hintText;
  const CustomSearchBar({super.key, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
        controller: TextEditingController(), hintText: hintText);
  }

  factory CustomSearchBar.searchRoomWidget() {
    return const CustomSearchBar(hintText: 'Search Room Number...',);
  }
    factory CustomSearchBar.searchUserNameWidget() {
    return const CustomSearchBar(hintText: 'Search by Username...',);
  }
}
