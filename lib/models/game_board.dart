import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:chess_flutter/models/cal_candidate_moves.dart';
import 'package:chess_flutter/models/chess_piece.dart';
import 'package:chess_flutter/models/room.dart';
import 'package:chess_flutter/models/square.dart';
import 'package:chess_flutter/provider/game_provider.dart';
import 'package:chess_flutter/screens/home_screen.dart';
import 'package:chess_flutter/services/manager/firebase_firestore_manager.dart';
import 'package:chess_flutter/services/manager/user_session_manager.dart';
import 'package:chess_flutter/services/method/hash_board.dart';
import 'package:chess_flutter/services/method/initializeBoard.dart';
import 'package:chess_flutter/services/style/color.dart';
import 'package:chess_flutter/services/style/seperate_square_method.dart';
import 'package:chess_flutter/services/widgets/custom_profile_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class GameBoard extends StatefulWidget {
  final bool isWhitePlayer;
  Room room;

  GameBoard({super.key, required this.isWhitePlayer, required this.room});

  @override
  State<GameBoard> createState() => _GameBoardState();
}

class _GameBoardState extends State<GameBoard> {
  late Room room;

  final GameProvider gameProvider = GameProvider();
  // 2D list presenting the chessboard,
  // with each position possibly containing a chess piece
  late List<List<ChessPiece?>> board;

  // The currently selected piece on the chess board
  // If no piece is selected, this is null
  ChessPiece? selectedPiece;

  // The row index of the selected piece
  /// Default value -1 indicated no piece is currently selected;
  int selectedRow = -1;

  // The col index of the selected piece
  // Default value -1 indicated no piece is currently selected;
  int selectedCol = -1;

  // A list of valid moves for the currently selected piece
  // each move is represented as a list with 2 elements: row and col
  List<List<int>> validMoves = [];

  // A list of white pieces that have been taken by the black player
  Map<String, int> whitePiecesTaken = {
    'pawn': 0,
    'rook': 0,
    'knight': 0,
    'bishop': 0,
    'queen': 0
  };

  // A list of black pieces that have been taken by the white player
  Map<String, int> blackPiecesTaken = {
    'pawn': 0,
    'rook': 0,
    'knight': 0,
    'bishop': 0,
    'queen': 0
  };

  // A booleon to indicate whose turn it is
  late bool isWhiteTurn;

  // initial position of kings (keep track of this to make it easier later to see if king is in check)
  List<int> whiteKingPosition = [7, 4];
  List<int> blackKingPosition = [0, 4];

  List<int> recentStartPosition = [-1, -1];
  List<int> recentEndPosition = [-1, -1];
  List<int> kingCheckedPosition = [-1, -1];

  List<int> lastDoubleMovedPawn = [-1, -1];

  int score = 0;

  List<dynamic> gameConditionList = [false, false, false, false, false, false];

  final player = AudioPlayer();
  bool isGameEnd = false;

  @override
  void initState() {
    super.initState();
    board = gameProvider.board;
    board = initializeBoard();
    room = widget.room;
    isWhiteTurn = (room.turn == room.whitePlayerUid);
    int myElo = FirebaseAuth.instance.currentUser!.uid == room.whitePlayerUid
        ? int.parse(room.whitePlayerElo)
        : int.parse(room.blackPlayerElo);
    int K = 30;
    double P1 = 1.0 /
        (1.0 +
            pow(
                10,
                ((int.parse(room.whitePlayerElo) -
                        int.parse(room.blackPlayerElo)) /
                    400)));
    double P2 = 1.0 /
        (1.0 +
            pow(
                10,
                ((int.parse(room.blackPlayerElo) -
                        int.parse(room.whitePlayerElo)) /
                    400)));
    FirebaseFirestore.instance
        .collection("rooms")
        .doc(room.roomId)
        .snapshots()
        .listen((event) {
      room = Room.fromMap(event.data()!);
      if (room.gameConditions["resign"]) {
        playNotifySound();
        String winnerUid;
        winnerUid =
            room.turn == "White" ? room.blackPlayerUid : room.whitePlayerUid;
        double DP = room.turn == "White" ? P1 : P2;

        String currentUid = FirebaseAuth.instance.currentUser!.uid;
        if (isGameEnd == false) {
          isGameEnd = true;
          FirebaseFirestoreManager()
              .updateElo("have winner", winnerUid, currentUid, myElo, DP, K);
        }
        showDialog(
            context: context,
            builder: (context) => SizedBox(
                  width: 300,
                  child: AlertDialog(
                    backgroundColor: overlayColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0)),
                    title: const DefaultTextStyle(
                      style: TextStyle(
                        fontSize: 28.0, // Set the font size
                        fontWeight: FontWeight.bold, // Set the font weight
                        color:
                            Color.fromARGB(255, 255, 255, 255), // Set the color
                      ),
                      child: Center(child: const Text('Game End')),
                    ),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Winner',
                          style: TextStyle(
                            fontSize: 22.0,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 255, 255, 255),
                          ),
                        ),
                        const SizedBox(height: 10.0),
                        CustomProfileImage(image: Image.network(room.roomType)),
                        const SizedBox(height: 10.0),
                        Text(
                          '${room.turn} resigned!',
                          style: const TextStyle(
                            fontSize: 22.0,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 255, 255, 255),
                          ),
                        ),
                      ],
                    ),
                    actions: [
                      Center(
                        child: TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pushReplacementNamed(
                                context, HomeScreen.routeName);
                          },
                          child: const DefaultTextStyle(
                            style: TextStyle(
                              fontSize: 18.0, // Set the font size
                              fontWeight:
                                  FontWeight.bold, // Set the font weight
                              color: Color.fromARGB(
                                  255, 255, 255, 255), // Set the color
                            ),
                            child: Text('Exit'),
                          ),
                          style: TextButton.styleFrom(
                            backgroundColor: const Color(
                                0xff485061), // This is the background color of the button
                          ),
                        ),
                      ),
                    ],
                  ),
                ));
        UserSessionManager.deleteRoom(room.roomId);
        return;
      }
      if (room.gameConditions['checkmate']) {
        String winnerUid;
        winnerUid = !isWhiteTurn ? room.blackPlayerUid : room.whitePlayerUid;
        double DP = isWhiteTurn ? P2 : P1;

        String currentUid = FirebaseAuth.instance.currentUser!.uid;
        if (isGameEnd == false) {
          isGameEnd = true;
          FirebaseFirestoreManager()
              .updateElo("have winner", winnerUid, currentUid, myElo, DP, K);
        }

        playNotifySound();
        showDialog(
            context: context,
            builder: (context) => SizedBox(
                  width: 300,
                  child: AlertDialog(
                    backgroundColor: overlayColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0)),
                    title: const DefaultTextStyle(
                      style: TextStyle(
                        fontSize: 28.0, // Set the font size
                        fontWeight: FontWeight.bold, // Set the font weight
                        color:
                            Color.fromARGB(255, 255, 255, 255), // Set the color
                      ),
                      child: Center(child: Text('Game End')),
                    ),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Winner',
                          style: TextStyle(
                            fontSize: 22.0,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 255, 255, 255),
                          ),
                        ),
                        const SizedBox(height: 10.0),
                        CustomProfileImage(image: Image.network(room.roomType)),
                        const SizedBox(height: 10.0),
                        Text(
                          '${isWhiteTurn ? room.whitePlayerUsername : room.blackPlayerUsername} wins!',
                          style: const TextStyle(
                            fontSize: 22.0,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 255, 255, 255),
                          ),
                        ),
                      ],
                    ),
                    actions: [
                      Center(
                        child: TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pushReplacementNamed(
                                context, HomeScreen.routeName);
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: const Color(
                                0xff485061), // This is the background color of the button
                          ),
                          child: const DefaultTextStyle(
                            style: TextStyle(
                              fontSize: 18.0, // Set the font size
                              fontWeight:
                                  FontWeight.bold, // Set the font weight
                              color: Color.fromARGB(
                                  255, 255, 255, 255), // Set the color
                            ),
                            child: Text('Exit'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ));
        UserSessionManager.deleteRoom(room.roomId);
        return;
      }
      if (room.gameConditions['stalemate']) {
        String winnerUid =
            !isWhiteTurn ? room.whitePlayerUid : room.blackPlayerUid;
        String currentUid = FirebaseAuth.instance.currentUser!.uid;
        double DP =
            FirebaseAuth.instance.currentUser!.uid == room.whitePlayerUid
                ? P1
                : P2;
        if (isGameEnd == false) {
          isGameEnd = true;
          FirebaseFirestoreManager()
              .updateElo("Draw", winnerUid, currentUid, myElo, DP, K);
        }

        playNotifySound();
        showDialog(
            context: context,
            builder: (context) => Container(
                  width: 300,
                  child: AlertDialog(
                    backgroundColor: overlayColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0)),
                    title: const DefaultTextStyle(
                      style: TextStyle(
                        fontSize: 28.0, // Set the font size
                        fontWeight: FontWeight.bold, // Set the font weight
                        color:
                            Color.fromARGB(255, 255, 255, 255), // Set the color
                      ),
                      child: Center(child: Text('Game End')),
                    ),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Draw',
                          style: TextStyle(
                            fontSize: 22.0,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 255, 255, 255),
                          ),
                        ),
                        const SizedBox(height: 10.0),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomProfileImage(
                                image: Image.network(room.playerImgUrl1)),
                            const SizedBox(
                              width: 10.0,
                            ),
                            CustomProfileImage(
                                image: Image.network(room.playerImgUrl2)),
                          ],
                        ),
                      ],
                    ),
                    actions: [
                      Center(
                        child: TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pushReplacementNamed(
                                context, HomeScreen.routeName);
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: const Color(
                                0xff485061), // This is the background color of the button
                          ),
                          child: const DefaultTextStyle(
                            style: TextStyle(
                              fontSize: 18.0, // Set the font size
                              fontWeight:
                                  FontWeight.bold, // Set the font weight
                              color: Color.fromARGB(
                                  255, 255, 255, 255), // Set the color
                            ),
                            child: Text('Exit'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ));
        UserSessionManager.deleteRoom(room.roomId);
        return;
      }
      print(room);
      print(room.gameConditions);
      print(room.turn);
      board = hashBoardFromStrings(room.board);
      score = 0;
      for (int i = 0; i < 8; i++) {
        for (int j = 0; j < 8; j++) {
          if (board[i][j] != null) {
            if (board[i][j]!.type == ChessPieceType.king) {
              if (board[i][j]!.isWhite) {
                whiteKingPosition = [i, j];
              } else {
                blackKingPosition = [i, j];
              }
            } else {
              if (board[i][j]!.isWhite) {
                score += board[i][j]!.point;
              } else {
                score -= board[i][j]!.point;
              }
            }
          }
        }
      }

      setState(() {
        isWhiteTurn = room.turn == room.whitePlayerUid;
        if (room.gameConditions['check']) {
          playCheckSound();
        } else if (room.gameConditions['capture']) {
          playCaptureSound();
        } else if (room.gameConditions['castling']) {
          playCastlingSound();
        } else if (room.gameConditions['promotion']) {
          playPromotionSound();
        } else {
          playMoveSound();
        }
        gameConditionList = [false, false, false, false, false, false, false];
      });
    });
  }

  // INITIALIZE BOARD

  // USER SELECTED A PIECE
  void pieceSelected(int row, int col) {
    setState(() {
      // No piece has been selected yet, this is the first selection
      if (selectedPiece == null && board[row][col] != null) {
        if (board[row][col]!.isWhite == isWhiteTurn) {
          selectedPiece = board[row][col];
          selectedRow = row;
          selectedCol = col;
        }
      }

      // there is a piece already selected, but user can select another one of their piece
      else if (board[row][col] != null &&
          board[row][col]!.isWhite == selectedPiece!.isWhite) {
        selectedPiece = board[row][col];
        selectedRow = row;
        selectedCol = col;
      }

      // if there is a piece selected and user taps on a square that is a valid move, move there
      else if (selectedPiece != null &&
          validMoves.any((element) => element[0] == row && element[1] == col)) {
        movePiece(row, col);
      }

      // if a piece is selected , calculate it's valid moves
      validMoves = calculateRealValidMoves(
          selectedRow, selectedCol, selectedPiece, true);
    });
  }

  // CALCULATE RAW VALID MOVES
  List<List<int>> calculateRawValidMoves(int row, int col, ChessPiece? piece) {
    List<List<int>> candidateMoves = [];

    if (piece == null) {
      return [];
    }

    // different directions based on their color
    int direction = piece.isWhite ? -1 : 1;

    switch (piece.type) {
      case ChessPieceType.pawn:
        // pawns can move forward if the square is not occpied
        if (isInBoard(row + direction, col) &&
            board[row + direction][col] == null) {
          candidateMoves.add([row + direction, col]);
        }

        // pawns can move 2 square forward if they are at their initial positions
        if ((row == 1 && !piece.isWhite) || (row == 6 && piece.isWhite)) {
          if (isInBoard(row + 2 * direction, col) &&
              board[row + 2 * direction][col] == null &&
              board[row + direction][col] == null) {
            candidateMoves.add([row + 2 * direction, col]);
          }
        }

        // pawns can kill diagonally
        if (isInBoard(row + direction, col - 1) &&
            board[row + direction][col - 1] != null &&
            board[row + direction][col - 1]!.isWhite != piece.isWhite) {
          candidateMoves.add([row + direction, col - 1]);
        }
        if (isInBoard(row + direction, col + 1) &&
            board[row + direction][col + 1] != null &&
            board[row + direction][col + 1]!.isWhite != piece.isWhite) {
          candidateMoves.add([row + direction, col + 1]);
        }

        if (row == (piece.isWhite ? 3 : 4)) {
          if (isInBoard(row, col - 1) &&
              board[row][col - 1] != null &&
              board[row][col - 1]!.isWhite != piece.isWhite &&
              board[row][col - 1] is Pawn && // Check if the piece is a Pawn
              (board[row][col - 1] as Pawn).justDoubleMoved) {
            // Access justDoubleMoved
            candidateMoves.add([row + direction, col - 1]);
          }
          if (isInBoard(row, col + 1) &&
              board[row][col + 1] != null &&
              board[row][col + 1]!.isWhite != piece.isWhite &&
              board[row][col + 1] is Pawn && // Check if the piece is a Pawn
              (board[row][col + 1] as Pawn).justDoubleMoved) {
            // Access justDoubleMoved
            candidateMoves.add([row + direction, col + 1]);
          }
        }

        break;
      case ChessPieceType.rook:
        // horizontal and vertical directions
        var directions = [
          [-1, 0], // up
          [1, 0], // down
          [0, -1], // left
          [0, 1], // right
        ];

        for (var direction in directions) {
          var i = 1;
          while (true) {
            var newRow = row + i * direction[0];
            var newCol = col + i * direction[1];
            if (!isInBoard(newRow, newCol)) {
              break;
            }
            if (board[newRow][newCol] != null) {
              if (board[newRow][newCol]!.isWhite != piece.isWhite) {
                candidateMoves.add([newRow, newCol]); // kill
              }
              break; // blocked
            }
            candidateMoves.add([newRow, newCol]);
            i++;
          }
        }
        break;
      case ChessPieceType.knight:
        // all eight possible L shapes the knight can move
        var knightMoves = [
          [-2, -1], // up 2 left 1
          [-2, 1], // up 2 right 1
          [-1, -2], // up 1 left 2
          [-1, 2], // up 1 right 2
          [1, -2], // down 1 left 2
          [1, 2], // down 1 right 2
          [2, -1], // down 2 left 1
          [2, 1], // down 2 right 1
        ];

        for (var move in knightMoves) {
          var newRow = row + move[0];
          var newCol = col + move[1];
          if (!isInBoard(newRow, newCol)) {
            continue;
          }
          if (board[newRow][newCol] != null) {
            if (board[newRow][newCol]!.isWhite != piece.isWhite) {
              candidateMoves.add([newRow, newCol]); // kill
            }
            continue; // blocked
          }
          candidateMoves.add([newRow, newCol]);
        }
        break;
      case ChessPieceType.bishop:
        // diagonal directions
        var directions = [
          [-1, -1], // up left
          [-1, 1], // up right
          [1, -1], // down left
          [1, 1], // down right
        ];

        for (var direction in directions) {
          var i = 1;
          while (true) {
            var newRow = row + i * direction[0];
            var newCol = col + i * direction[1];
            if (!isInBoard(newRow, newCol)) {
              break;
            }
            if (board[newRow][newCol] != null) {
              if (board[newRow][newCol]!.isWhite != piece.isWhite) {
                candidateMoves.add([newRow, newCol]); // kill
              }
              break; // block
            }
            candidateMoves.add([newRow, newCol]);
            i++;
          }
        }
        break;
      case ChessPieceType.queen:
        // all eight directions: up, down, left, right, and 4 diagonals
        var directions = [
          [-1, 0], // up
          [1, 0], // down
          [0, -1], // left
          [0, 1], // right
          [-1, -1], // up left
          [-1, 1], // up right
          [1, -1], // down left
          [1, 1], // down right
        ];

        for (var direction in directions) {
          var i = 1;
          while (true) {
            var newRow = row + i * direction[0];
            var newCol = col + i * direction[1];
            if (!isInBoard(newRow, newCol)) {
              break;
            }
            if (board[newRow][newCol] != null) {
              if (board[newRow][newCol]!.isWhite != piece.isWhite) {
                candidateMoves.add([newRow, newCol]); // kill
              }
              break; // block
            }
            candidateMoves.add([newRow, newCol]);
            i++;
          }
        }
        break;
      case ChessPieceType.king:
        // all eight directions
        var directions = [
          [-1, 0], // up
          [1, 0], // down
          [0, -1], // left
          [0, 1], // right
          [-1, -1], // up left
          [-1, 1], // up right
          [1, -1], // down left
          [1, 1], // down right
        ];

        for (var direction in directions) {
          var newRow = row + direction[0];
          var newCol = col + direction[1];
          if (!isInBoard(newRow, newCol)) {
            continue;
          }
          if (board[newRow][newCol] != null) {
            if (board[newRow][newCol]!.isWhite != piece.isWhite) {
              candidateMoves.add([newRow, newCol]); // kill
            }
            continue; // block
          }
          candidateMoves.add([newRow, newCol]);
        }

        // add castling move
        if (board[7][7] != null &&
            board[7][7]!.type == ChessPieceType.rook &&
            board[7][7]!.isWhite &&
            board[7][7]!.hasMoved == false &&
            board[7][5] == null &&
            board[7][6] == null &&
            piece.hasMoved == false &&
            !isSquareUnderAttack(7, 4, true)) {
          candidateMoves.add([7, 6]);
        }
        if (board[7][0] != null &&
            board[7][0]!.type == ChessPieceType.rook &&
            board[7][0]!.isWhite &&
            board[7][0]!.hasMoved == false &&
            board[7][1] == null &&
            board[7][2] == null &&
            board[7][3] == null &&
            piece.hasMoved == false &&
            !isSquareUnderAttack(7, 4, true)) {
          candidateMoves.add([7, 2]);
        }

        if (board[0][7] != null &&
            board[0][7]!.type == ChessPieceType.rook &&
            !board[0][7]!.isWhite &&
            board[0][7]!.hasMoved == false &&
            board[0][5] == null &&
            board[0][6] == null &&
            piece.hasMoved == false &&
            !isSquareUnderAttack(0, 4, true)) {
          candidateMoves.add([0, 6]);
        }
        if (board[0][0] != null &&
            board[0][0]!.type == ChessPieceType.rook &&
            !board[0][0]!.isWhite &&
            board[0][0]!.hasMoved == false &&
            board[0][1] == null &&
            board[0][2] == null &&
            board[0][3] == null &&
            piece.hasMoved == false &&
            !isSquareUnderAttack(0, 4, true)) {
          candidateMoves.add([0, 2]);
        }

        break;
      default:
    }

    return candidateMoves;
  }

  // CALCULATE REAL VALID MOVES
  List<List<int>> calculateRealValidMoves(
      int row, int col, ChessPiece? piece, bool checkSimulation) {
    List<List<int>> realValidMoves = [];
    List<List<int>> candidateMoves = calculateRawValidMoves(row, col, piece);

    // after generating all candidate moves, filter out any that would result in a check
    if (checkSimulation) {
      for (var move in candidateMoves) {
        int endRow = move[0];
        int endCol = move[1];

        // this will simulate the future move to see if it's safe
        if (simulatedMoveIsSafe(piece!, row, col, endRow, endCol)) {
          realValidMoves.add(move);
        }
      }
    } else {
      realValidMoves = candidateMoves;
    }

    return realValidMoves;
  }

  // MOVE PIECE
  Future<void> movePiece(int newRow, int newCol) async {
    // if the new spot has an enemy piece
    if (board[newRow][newCol] != null) {
      gameConditionList[3] = true;
      // add the captured piece to the appropriate list
      var capturedPiece = board[newRow][newCol];
      if (capturedPiece!.isWhite) {
        switch (capturedPiece.type) {
          case ChessPieceType.pawn:
            whitePiecesTaken['pawn'] = whitePiecesTaken['pawn']! + 1;
            break;
          case ChessPieceType.knight:
            whitePiecesTaken['knight'] = whitePiecesTaken['knight']! + 1;
            break;
          case ChessPieceType.bishop:
            whitePiecesTaken['bishop'] = whitePiecesTaken['bishop']! + 1;
            break;
          case ChessPieceType.rook:
            whitePiecesTaken['rook'] = whitePiecesTaken['rook']! + 1;
            break;
          case ChessPieceType.queen:
            whitePiecesTaken['queen'] = whitePiecesTaken['queen']! + 1;
            break;
          default:
        }
      } else {
        switch (capturedPiece.type) {
          case ChessPieceType.pawn:
            blackPiecesTaken['pawn'] = blackPiecesTaken['pawn']! + 1;
            break;
          case ChessPieceType.knight:
            blackPiecesTaken['knight'] = blackPiecesTaken['knight']! + 1;
            break;
          case ChessPieceType.bishop:
            blackPiecesTaken['bishop'] = blackPiecesTaken['bishop']! + 1;
            break;
          case ChessPieceType.rook:
            blackPiecesTaken['rook'] = blackPiecesTaken['rook']! + 1;
            break;
          case ChessPieceType.queen:
            blackPiecesTaken['queen'] = blackPiecesTaken['queen']! + 1;
            break;
          default:
        }
      }
    }

    // check if the piece being moved is a king
    if (selectedPiece!.type == ChessPieceType.king) {
      // update the appropriate king pos
      if (selectedPiece!.isWhite) {
        whiteKingPosition = [newRow, newCol];
      } else {
        blackKingPosition = [newRow, newCol];
      }

      // check if the king is castling
      if (!selectedPiece!.hasMoved && (newCol - selectedCol).abs() > 1) {
        gameConditionList[4] = true;
        // kingside castling
        if (newCol > selectedCol) {
          // move the rook
          var rook = board[selectedRow][7];
          board[selectedRow][7] = null;
          board[selectedRow][5] = rook;
        }
        // queenside castling
        else {
          // move the rook
          var rook = board[selectedRow][0];
          board[selectedRow][0] = null;
          board[selectedRow][3] = rook;
        }
      }
    } else if (selectedPiece!.type == ChessPieceType.pawn) {
      lastDoubleMovedPawn = [-1, -1];
      if ((newRow - selectedRow).abs() == 2) {
        lastDoubleMovedPawn = [newRow, newCol];
      } else if ((newRow - selectedRow).abs() == 1 &&
          newCol != selectedCol &&
          board[newRow][newCol] == null) {
        // En passant capture
        board[selectedRow][newCol] = null; // Remove the captured pawn
      } else if ((selectedPiece!.isWhite && newRow == 0) ||
          (!selectedPiece!.isWhite && newRow == 7)) {
        // The pawn has reached the opposite end of the board and can be promoted
        await selectPromotionPiece(context, selectedPiece!.isWhite)
            .then((promotionPiece) {
          if (promotionPiece != null) {
            gameConditionList[5] = true;
            selectedPiece = promotionPiece;
          }
        });
      }
    }

    // move the piece and clear the old spot
    board[newRow][newCol] = selectedPiece;
    board[selectedRow][selectedCol] = null;

    // save the recent start and end position
    recentStartPosition = [selectedRow, selectedCol];
    recentEndPosition = [newRow, newCol];

    // see if any kings are under attack
    if (isKingInCheck(!isWhiteTurn)) {
      gameConditionList[2] = true;
      kingCheckedPosition =
          !isWhiteTurn ? whiteKingPosition : blackKingPosition;
    } else {
      gameConditionList[2] = false;
    }

    selectedPiece!.hasMoved = true;
    print('select markkkkkk : ${selectedPiece!.hasMoved}');

    // clear selection
    setState(() {
      selectedPiece = null;
      selectedRow = -1;
      selectedCol = -1;
      validMoves = [];
    });

    // check if it's check mate
    if (isCheckMate(!isWhiteTurn)) {
      gameConditionList[0] = true;
      FirebaseFirestore.instance.collection("rooms").doc(room.roomId).update({
        "gameConditions": {
          'checkmate': gameConditionList[0],
          'stalemate': gameConditionList[1],
          'check': gameConditionList[2],
          'capture': gameConditionList[3],
          'castling': gameConditionList[4],
          'promotion': gameConditionList[5],
          'resign': false,
        },
        "roomType": UserSessionManager.user.profileImagesUrl
      });
      return;
    } else if (isStatement(!isWhiteTurn)) {
      gameConditionList[1] = true;
      FirebaseFirestore.instance.collection("rooms").doc(room.roomId).update({
        "gameConditions": {
          'checkmate': gameConditionList[0],
          'stalemate': gameConditionList[1],
          'check': gameConditionList[2],
          'capture': gameConditionList[3],
          'castling': gameConditionList[4],
          'promotion': gameConditionList[5],
          'resign': false,
        },
        "roomType": UserSessionManager.user.profileImagesUrl
      });
      return;
    }

    changeTurn();
  }

  // change turns
  void changeTurn() {
    // Change turns
    if (room.turn == room.whitePlayerUid) {
      room.turn = room.blackPlayerUid;
      FirebaseFirestore.instance.collection("rooms").doc(room.roomId).update({
        "board": hashBoardToString(board, lastDoubleMovedPawn),
        "gamePositions": {
          'recentPosition': [
            recentStartPosition[0],
            recentStartPosition[1],
            recentEndPosition[0],
            recentEndPosition[1]
          ],
          'checkPosition': kingCheckedPosition,
        },
        "gameConditions": {
          'checkmate': gameConditionList[0],
          'stalemate': gameConditionList[1],
          'check': gameConditionList[2],
          'capture': gameConditionList[3],
          'castling': gameConditionList[4],
          'promotion': gameConditionList[5],
          'resign': false,
        },
        "whitePiecesTaken": whitePiecesTaken,
        "blackPiecesTaken": blackPiecesTaken,
        "turn": room.blackPlayerUid,
      });
    } else {
      room.turn = room.whitePlayerUid;
      FirebaseFirestore.instance.collection("rooms").doc(room.roomId).update({
        "board": hashBoardToString(board, lastDoubleMovedPawn),
        "gamePositions": {
          'recentPosition': [
            recentStartPosition[0],
            recentStartPosition[1],
            recentEndPosition[0],
            recentEndPosition[1]
          ],
          'checkPosition': kingCheckedPosition,
        },
        "gameConditions": {
          'checkmate': gameConditionList[0],
          'stalemate': gameConditionList[1],
          'check': gameConditionList[2],
          'capture': gameConditionList[3],
          'castling': gameConditionList[4],
          'promotion': gameConditionList[5],
          'resign': false,
        },
        "whitePiecesTaken": whitePiecesTaken,
        "blackPiecesTaken": blackPiecesTaken,
        "turn": room.whitePlayerUid,
      });
    }
    isWhiteTurn = !isWhiteTurn;
  }

  // IS KING IN CHECK?
  bool isKingInCheck(bool isWhiteKing) {
    // get the position of the king
    List<int> kingPosition =
        isWhiteKing ? whiteKingPosition : blackKingPosition;

    // check if any enemy piece can attack the king
    for (int i = 0; i < 8; i++) {
      for (int j = 0; j < 8; j++) {
        // skip empty squares and pieces of the same color as the king
        if (board[i][j] == null || board[i][j]!.isWhite == isWhiteKing) {
          continue;
        }

        List<List<int>> pieceValidMoves =
            calculateRealValidMoves(i, j, board[i][j], false);

        // check if the king's position is in this piece's valid moves
        if (pieceValidMoves.any((move) =>
            move[0] == kingPosition[0] && move[1] == kingPosition[1])) {
          return true;
        }
      }
    }
    return false;
  }

  // SIMULATE A FUTURE MOVE TO SEE IF IT'S SAFE (DOESN'T PUT YOUR OWN KING UNDER ATTACK!)
  bool simulatedMoveIsSafe(
      ChessPiece piece, int startRow, int startCol, int endRow, int endCol) {
    // save the current board state
    ChessPiece? originalDestinationPiece = board[endRow][endCol];

    // if the piece is the king, save it's current position and update to the new one
    List<int>? originalKingPosition;
    if (piece.type == ChessPieceType.king) {
      originalKingPosition =
          piece.isWhite ? whiteKingPosition : blackKingPosition;

      // update the king position
      if (piece.isWhite) {
        whiteKingPosition = [endRow, endCol];
      } else {
        blackKingPosition = [endRow, endCol];
      }

      // check if the king is castling
      if (!piece.hasMoved && (endCol - startCol).abs() > 1) {
        // kingside castling
        if (endCol > startCol) {
          // check if the squares the king would pass through are under attack
          if (isSquareUnderAttack(startRow, startCol + 1, piece.isWhite) ||
              isSquareUnderAttack(startRow, startCol + 2, piece.isWhite)) {
            return false; // Not a safe move
          }
        }
        // queenside castling
        else {
          // check if the squares the king would pass through are under attack
          if (isSquareUnderAttack(startRow, startCol - 1, piece.isWhite) ||
              isSquareUnderAttack(startRow, startCol - 2, piece.isWhite)) {
            return false; // Not a safe move
          }
        }
      }
    }

    // simulate the move
    board[endRow][endCol] = piece;
    board[startRow][startCol] = null;

    // check if our own king is under attack
    bool kingInCheck = isKingInCheck(piece.isWhite);

    // restore board to original state
    board[startRow][startCol] = piece;
    board[endRow][endCol] = originalDestinationPiece;

    // if the piece was the king, restore it original position
    if (piece.type == ChessPieceType.king) {
      if (piece.isWhite) {
        whiteKingPosition = originalKingPosition!;
      } else {
        blackKingPosition = originalKingPosition!;
      }
    }

    // if king is in check, means it's not a safe move. safe move = false
    return !kingInCheck;
  }

  // IS IT CHECK MATE?
  bool isCheckMate(bool isWhiteKing) {
    // if the king is not in check, then it's not checkmate
    if (!isKingInCheck(isWhiteKing)) {
      return false;
    }

    // if there is at least one legal move for any of the player's pieces, then it's not check mate
    for (int i = 0; i < 8; i++) {
      for (int j = 0; j < 8; j++) {
        // skip empty squares and pieces of the other color
        if (board[i][j] == null || board[i][j]!.isWhite != isWhiteKing) {
          continue;
        }

        List<List<int>> pieceValidMoves =
            calculateRealValidMoves(i, j, board[i][j], true);

        // if this piece has any valid moves, then it's not checkmate
        if (pieceValidMoves.isNotEmpty) {
          return false;
        }
      }
    }

    // if non of the above conditions are met, then there are no legal moves left to make
    // it's check mate!
    return true;
  }

  bool isStatement(bool isWhiteTurn) {
    for (int i = 0; i < 8; i++) {
      for (int j = 0; j < 8; j++) {
        // Skip empty squares and pieces of the opposite color
        if (board[i][j] == null || board[i][j]!.isWhite != isWhiteTurn) {
          continue;
        }

        List<List<int>> pieceValidMoves =
            calculateRealValidMoves(i, j, board[i][j], true);

        // If this piece has any valid moves, it's not a stalemate
        if (pieceValidMoves.isNotEmpty) {
          return false;
        }
      }
    }

    // If no piece has a valid move, it's a stalemate
    return true;
  }

  bool isSquareUnderAttack(int row, int col, bool isWhite) {
    // Check all squares for opponent's pieces
    for (int i = 0; i < 8; i++) {
      for (int j = 0; j < 8; j++) {
        ChessPiece? piece = board[i][j];
        // If there is a piece and it's an opponent's piece
        if (piece != null && piece.isWhite != isWhite) {
          // Get the candidate moves for the piece
          List<List<int>> candidateMoves =
              getCandidateMoves(piece, i, j, board);
          // If one of the moves is the square in question, it's under attack
          for (List<int> move in candidateMoves) {
            if (move[0] == row && move[1] == col) {
              return true;
            }
          }
        }
      }
    }

    // If no opponent's piece can move to the square, it's not under attack
    return false;
  }

  Future<ChessPiece?> selectPromotionPiece(
      BuildContext context, bool isWhite) async {
    return await showDialog<ChessPiece>(
        context: context,
        builder: (BuildContext context) {
          return SimpleDialog(
            title: const Text('Choose a piece'),
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SimpleDialogOption(
                    onPressed: () {
                      Navigator.pop(context, Queen(isWhite: isWhite));
                    },
                    child: Image.asset(
                      isWhite
                          ? 'assets/images/w_queen.png'
                          : 'assets/images/b_queen.png',
                      width: 50.0,
                      height: 50.0,
                    ),
                  ),
                  SimpleDialogOption(
                    onPressed: () {
                      Navigator.pop(context, Rook(isWhite: isWhite));
                    },
                    child: Image.asset(
                      isWhite
                          ? 'assets/images/w_rook.png'
                          : 'assets/images/b_rook.png',
                      width: 50.0,
                      height: 50.0,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SimpleDialogOption(
                    onPressed: () {
                      Navigator.pop(context, Bishop(isWhite: isWhite));
                    },
                    child: Image.asset(
                      isWhite
                          ? 'assets/images/w_bishop.png'
                          : 'assets/images/b_bishop.png',
                      width: 50.0,
                      height: 50.0,
                    ),
                  ),
                  SimpleDialogOption(
                    onPressed: () {
                      Navigator.pop(context, Knight(isWhite: isWhite));
                    },
                    child: Image.asset(
                      isWhite
                          ? 'assets/images/w_knight.png'
                          : 'assets/images/b_knight.png',
                      width: 50.0,
                      height: 50.0,
                    ),
                  ),
                ],
              ),
            ],
          );
        });
  }

  // RESET TO NEW GAME
  void resetGame() {
    Navigator.pop(context);
    board = initializeBoard();
    whitePiecesTaken.clear();
    blackPiecesTaken.clear();
    whiteKingPosition = [7, 4];
    blackKingPosition = [0, 4];
    setState(() {});
  }

  int calculatePoints() {
    int points = 0;

    for (List<ChessPiece?> row in board) {
      for (ChessPiece? piece in row) {
        if (piece != Null) {
          points += piece!.isWhite ? piece.point : -piece.point;
        }
      }
    }

    return points;
  }

  Future<void> playMoveSound() async {
    player.audioCache = AudioCache(prefix: 'assets/audios/');
    await player.play(AssetSource('move-self.mp3'));
  }

  Future<void> playCaptureSound() async {
    player.audioCache = AudioCache(prefix: 'assets/audios/');
    await player.play(AssetSource('capture.mp3'));
  }

  Future<void> playNotifySound() async {
    player.audioCache = AudioCache(prefix: 'assets/audios/');
    await player.play(AssetSource('notify.mp3'));
  }

  Future<void> playCastlingSound() async {
    player.audioCache = AudioCache(prefix: 'assets/audios/');
    await player.play(AssetSource('castle.mp3'));
  }

  Future<void> playCheckSound() async {
    player.audioCache = AudioCache(prefix: 'assets/audios/');
    await player.play(AssetSource('move-check.mp3'));
  }

  Future<void> playPromotionSound() async {
    player.audioCache = AudioCache(prefix: 'assets/audios/');
    await player.play(AssetSource('promote.mp3'));
  }

  @override
  Widget build(BuildContext context) {
    print('whiteKingPosition $whiteKingPosition');
    print('blackKingPosition $blackKingPosition');
    print('----------');
    return Container(
      height: 400,
      width: 400,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 10.0),
      ),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: GridView.builder(
          itemCount: 8 * 8,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 8),
          itemBuilder: (context, index) {
            // get the row and col position of this square
            int row = index ~/ 8;
            int col = index % 8;

            // check if this square is selected
            bool isSelected = selectedRow == row && selectedCol == col;

            // check if this square is a valid move
            bool isValidMove = false;
            bool haveCapturePiece = false;
            for (var position in validMoves) {
              // compare row and col
              if (position[0] == row && position[1] == col) {
                isValidMove = true;
                if (board[row][col] != null &&
                    board[row][col]!.isWhite != isWhiteTurn) {
                  haveCapturePiece = true;
                }
                // Check for en passant capture
                else if (board[selectedRow][selectedCol] is Pawn &&
                    (selectedRow - row).abs() == 1 &&
                    selectedCol != col &&
                    board[row][col] == null) {
                  haveCapturePiece = true;
                }
              }
            }

            // get the position of the king
            bool isKingCheckSquare = room.gameConditions['check'] &&
                (row == room.gamePositions['checkPosition'][0] &&
                    col == room.gamePositions['checkPosition'][1]);

            return Square(
              isWhite: isWhite(index),
              piece: board[row][col],
              isSelected: isSelected,
              isValidMove: isValidMove,
              wasLastMove: (room.gamePositions['recentPosition'][0] == row &&
                      room.gamePositions['recentPosition'][1] == col) ||
                  (room.gamePositions['recentPosition'][2] == row &&
                      room.gamePositions['recentPosition'][3] == col),
              isKingInCheck: isKingCheckSquare,
              haveCapturePiece: haveCapturePiece,
              rotateImage: !widget.isWhitePlayer,
              onTap: () => (room.status == "playing")
                  ? (room.turn == FirebaseAuth.instance.currentUser!.uid
                      ? pieceSelected(row, col)
                      : null)
                  : null,
            );
          },
        ),
      ),
    );
  }
}
