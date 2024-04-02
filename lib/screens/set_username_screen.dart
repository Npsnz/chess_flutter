import 'package:chess_flutter/screens/home_screen.dart';
import 'package:chess_flutter/services/manager/firebase_firestore_manager.dart';
import 'package:chess_flutter/services/manager/user_session_manager.dart';
import 'package:chess_flutter/services/method/show_snack_bar.dart';
import 'package:chess_flutter/services/widgets/custom_button.dart';
import 'package:chess_flutter/services/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';

class SetUsernameScreen extends StatefulWidget {
  const SetUsernameScreen({super.key});
  static const String routeName = '/set-username';

  @override
  State<SetUsernameScreen> createState() => _SetUsernameScreenState();
}

class _SetUsernameScreenState extends State<SetUsernameScreen> {
  final _usernameController = TextEditingController();
  bool _isSearching = false;
  bool usernameExists = false;

  @override
  void initState() {
    super.initState();
    _usernameController.addListener(_onUsernameChanged);
  }

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  Future<void> _onUsernameChanged() async {
    String username = _usernameController.text;
    // Set _isSearching to true and rebuild the widget
    setState(() {
      _isSearching = true;
    });

    // Call your function that checks if the username exists in the database
    await checkIfUsernameExists(username);
    setState(() {
      _isSearching = false;
      if (_usernameController.text.isNotEmpty &&
          !_isSearching &&
          usernameExists) {
        showSnackBar(context, "username already exists");
      } else if (!usernameExists) {
        ScaffoldMessenger.of(context).clearSnackBars();
      }
    });
  }

  Future<void> checkIfUsernameExists(String username) async {
    // This is a placeholder for your actual database check
    // Replace this with your actual database check function
    usernameExists = await FirebaseFirestoreManager().usernameExists(username);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Set Username'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text(
                  'Set Your Username',
                  style: TextStyle(fontSize: 24),
                ),
                const SizedBox(height: 20),
                Stack(
                  alignment: Alignment.centerRight,
                  children: [
                    CustomTextField(
                      controller: _usernameController,
                      hintText: "username",
                      maxLegnth: 10,
                    ),
                    if (_isSearching)
                      const Padding(
                        padding: EdgeInsets.fromLTRB(0, 0, 15, 20),
                        child: SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                              color: Colors.grey, strokeWidth: 5.0),
                        ),
                      ),
                    if (usernameExists && !_isSearching)
                      const Padding(
                          padding: EdgeInsets.fromLTRB(0, 0, 15, 20),
                          child: Icon(
                            Icons.close,
                            color: Colors.red,
                          )),
                    if (!usernameExists &&
                        _usernameController.text.isNotEmpty &&
                        !_isSearching)
                      const Padding(
                        padding: EdgeInsets.fromLTRB(0, 0, 15, 20),
                        child: Icon(
                          Icons.check,
                          color: Colors.green,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
            CustomButton(
              onTap: () {
                UserSessionManager.changeUsername(_usernameController.text);
                _usernameController.clear();
                ScaffoldMessenger.of(context).clearSnackBars();
                Navigator.pushReplacementNamed(context, HomeScreen.routeName);
              },
              text: "Let's Play",
              enable: !usernameExists &&
                  _usernameController.text.isNotEmpty &&
                  !_isSearching,
            )
          ],
        ),
      ),
    );
  }
}
