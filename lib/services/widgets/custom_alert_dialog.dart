import 'dart:math';

import 'package:chess_flutter/models/room.dart';
import 'package:chess_flutter/screens/game_screen.dart';
import 'package:chess_flutter/screens/login_screen.dart';
import 'package:chess_flutter/screens/set_username_screen.dart';
import 'package:chess_flutter/services/manager/firebase_storage_manager.dart';
import 'package:chess_flutter/services/manager/user_session_manager.dart';
import 'package:chess_flutter/services/widgets/custom_button.dart';
import 'package:chess_flutter/services/widgets/custom_profile_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons/lucide_icons.dart';

class CreateGameAlertDialog extends StatelessWidget {
  final String roomType;
  String uid;
  CreateGameAlertDialog({super.key, required this.roomType, this.uid = ""});
  int? playAs;

  @override
  Widget build(BuildContext context) {
    HighLightButton highLightButton = HighLightButton();
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return AlertDialog(
      title: const Center(child: Text("Play As")),
      content: SizedBox(
        height: height / 9.7,
        width: width,
        child: Center(child: highLightButton),
      ),
      actions: [
        CustomButton(
            onTap: () async {
              playAs = highLightButton.selectedIndex;
              if (playAs != null && playAs != -1) {
                bool isWhitePlayer = playAs == 1
                    ? Random().nextBool()
                    : playAs == 0
                        ? true
                        : false;
                Room room = await UserSessionManager.createRoom(
                    isWhitePlayer, roomType);
                if (roomType == "private") {
                  UserSessionManager.requestMatch(uid, room.roomId);
                }
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => GameScreen(
                              room: room,
                            )));
              }
            },
            text: "Create Game")
      ],
    );
  }
}

class ConfirmLogoutAlertDialog extends StatelessWidget {
  const ConfirmLogoutAlertDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      actionsPadding: EdgeInsets.zero,
      contentPadding: const EdgeInsets.all(0),
      backgroundColor: Colors.grey[1500],
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10))),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                "Are you want to logout?",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              )),
          Divider(
            color: Colors.grey[700],
            height: 0.0,
          ),
          IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Cancel",
                        style: TextStyle(
                            fontSize: 19,
                            color: Color.fromARGB(255, 32, 143, 234))),
                  ),
                ),
                VerticalDivider(
                  color: Colors.grey[700],
                  width: 0.0,
                ),
                GestureDetector(
                  onTap: () {
                    UserSessionManager.logout();
                    Navigator.pop(context);
                    Navigator.pushReplacementNamed(
                        context, LoginScreen.routeName);
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Logout",
                        style: TextStyle(
                            color: Colors.red,
                            fontSize: 19,
                            fontWeight: FontWeight.w500)),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class ConfirmDeleteFriendAlertDialog extends StatelessWidget {
  final String uid;
  const ConfirmDeleteFriendAlertDialog({super.key, required this.uid});

  @override
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      actionsPadding: EdgeInsets.zero,
      contentPadding: const EdgeInsets.all(0),
      backgroundColor: Colors.grey[1500],
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10))),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                "Are you want delete this friend?",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              )),
          Divider(
            color: Colors.grey[700],
            height: 0.0,
          ),
          IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Cancel",
                        style: TextStyle(
                            fontSize: 19,
                            color: Color.fromARGB(255, 32, 143, 234))),
                  ),
                ),
                VerticalDivider(
                  color: Colors.grey[700],
                  width: 0.0,
                ),
                GestureDetector(
                  onTap: () async {
                    Navigator.pop(context);
                    await UserSessionManager.removeFriend(uid);
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Confirm",
                        style: TextStyle(
                            color: Colors.red,
                            fontSize: 19,
                            fontWeight: FontWeight.w500)),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class EditProfileAlertDialog extends StatefulWidget {
  const EditProfileAlertDialog({super.key});

  @override
  State<EditProfileAlertDialog> createState() => _EditProfileAlertDialogState();
}

class _EditProfileAlertDialogState extends State<EditProfileAlertDialog> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return AlertDialog(
      actionsPadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.zero,
      backgroundColor: Colors.grey[1500],
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10))),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: GestureDetector(
                child: Stack(
                  children: [
                    CustomProfileImage(
                        width: width / 3,
                        height: width / 3,
                        image: Image.network(
                            UserSessionManager.user.profileImagesUrl)),
                    Positioned.fill(
                      top: 110,
                      child: Container(
                          decoration: BoxDecoration(
                              borderRadius: const BorderRadius.only(
                                  bottomLeft: Radius.circular(10),
                                  bottomRight: Radius.circular(10)),
                              color: Colors.white.withOpacity(
                                  0.5)), // Semi-transparent black background
                          padding: const EdgeInsets.all(2),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.camera_alt,
                                color: Colors.black54,
                              ),
                              Text(
                                'Change',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          )),
                    )
                  ],
                ),
                onTap: () async {
                  ImagePicker imagePicker = ImagePicker();
                  XFile? file =
                      await imagePicker.pickImage(source: ImageSource.camera);

                  if (file == null) return;
                  String uniqueFileName =
                      DateTime.now().millisecondsSinceEpoch.toString();
                  try {
                    String imageUrl = await FirebaseStorageManager.uploadFile(
                        "images/profile-images",
                        "$uniqueFileName.jpg",
                        file.path);
                    await UserSessionManager.changeProfileImage(imageUrl);
                    setState(() {});
                  } catch (e) {}
                },
              ),
            ),
          ),
          //show username
          const Padding(
            padding: EdgeInsets.only(left: 20, bottom: 10),
            child: Text(
              "Username",
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 5),
                      child: Text(
                        UserSessionManager.user.username,
                        style: const TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 10, bottom: 5),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.pushNamed(
                              context, SetUsernameScreen.routeName);
                        },
                        child: const Row(
                          children: [
                            Icon(
                              LucideIcons.edit3,
                              color: Colors.blue,
                              size: 15,
                            ),
                            Column(
                              children: [
                                Text(
                                  "Edit",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                const Divider(
                  height: 0.0,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
