import 'package:chess_flutter/models/chess_piece.dart';
import 'package:chess_flutter/models/user.dart';
import 'package:chess_flutter/services/manager/firebase_firestore_manager.dart';
import 'package:flutter/material.dart';

class TopWidgetDetail extends StatefulWidget {
  String uid;
  TopWidgetDetail({super.key, required this.uid});

  @override
  State<TopWidgetDetail> createState() => _TopWidgetDetailState();
}

class _TopWidgetDetailState extends State<TopWidgetDetail> {
  List<ChessPiece> deadPieces = [Queen(isWhite: true)];

  @override
  Widget build(BuildContext context) {
    if (widget.uid == "") {
      return Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 73,
              width: 73,
              decoration:
                  BoxDecoration(borderRadius: BorderRadius.circular(11.0)),
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(11.0),
                  child: Image.asset(
                    'assets/images/profile.jpg',
                    fit: BoxFit.cover,
                  )),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(2, 0, 0, 0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 300,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Finding a Player...',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Text(""),
                    // LostPiecesWidget(),
                  ],
                )
              ],
            ),
          ),
        ],
      );
    }
    return FutureBuilder(
      future: FirebaseFirestoreManager().getUserByUid(widget.uid),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
        return Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 73,
              width: 73,
              decoration:
                  BoxDecoration(borderRadius: BorderRadius.circular(11.0)),
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(11.0),
                  child: Image.asset(
                    'assets/images/profile.jpg',
                    fit: BoxFit.cover,
                  )),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(2, 0, 0, 0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 300,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Finding a Player...',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Text(""),
                    // LostPiecesWidget(),
                  ],
                )
              ],
            ),
          ),
        ],
      );
        }
        User user = User.fromMap(snapshot.data as Map<String, dynamic>);
        return Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 73,
                width: 73,
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(11.0)),
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(11.0),
                    child: Image.network(
                      user.profileImagesUrl,
                      fit: BoxFit.cover,
                    )),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(2, 0, 0, 0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 300,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${user.username} (${user.elo.toString()})",
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const Row(
                    children: [
                      Text(""),
                      // LostPiecesWidget(),
                    ],
                  )
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
