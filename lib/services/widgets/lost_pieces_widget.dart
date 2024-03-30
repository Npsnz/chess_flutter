// import 'package:chess_flutter/models/chess_piece.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:chess_flutter/provider/game_provider.dart';

// class LostPiecesWidget extends StatelessWidget {
//   const LostPiecesWidget({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//           width: 30 * gameProvider.blackPiecesTaken.length.toDouble(),
//           height: 40,
//           child: Row(
//             children: gameProvider.blackPiecesTaken.map((piece) {
//               return SizedBox(
//                 child: Image.asset(piece.imagePath),
//                 width: 30,
//                 height: 40,
//               );
//             }).toList(),
//           ),
//         );
//   }
// }
