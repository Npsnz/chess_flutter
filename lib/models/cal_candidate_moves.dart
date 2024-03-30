import 'package:chess_flutter/models/chess_piece.dart';
import 'package:chess_flutter/services/style/seperate_square_method.dart';

List<List<int>> getCandidateMoves(
    ChessPiece piece, int row, int col, List<List<ChessPiece?>> board) {
  List<List<int>> candidateMoves = [];

  switch (piece.type) {
    case ChessPieceType.pawn:
      // Pawns can move forward one square, but capture diagonally
      // This code handles en passant and promotion
      int direction = piece.isWhite ? -1 : 1;
      if (isInBoard(row + direction, col) &&
          board[row + direction][col] == null) {
        candidateMoves.add([row + direction, col]);
        // Promotion
        if (row + direction == 0 || row + direction == 7) {
          // Add other promotion options here
          candidateMoves.add([row + direction, col]);
        }
      }
      // Capture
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
      // En passant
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

      break;
    default:
  }

  return candidateMoves;
}
