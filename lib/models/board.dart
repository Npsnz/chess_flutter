// import 'package:chess_flutter/models/chess_piece.dart';

// class Board {
//   final List<List<ChessPiece>> board;

//   Board({required this.board});

//   void createCells() {
//     for (int y = 0; y < boardSize; y++) {
//       final List<Cell> row = [];

//       for (int x = 0; x < boardSize; x++) {
//         if ((x + y) % 2 != 0) {
//           row.add(Cell.white(board: this, position: CellPosition(x, y)));
//         } else {
//           row.add(Cell.black(board: this, position: CellPosition(x, y)));
//         }
//       }

//       cells.add(row);
//     }
//   }

//   void pushFigureLoLost(Figure lostFigure) {
//     if (lostFigure.isBlack) {
//       blackLost.push(lostFigure);
//     }

//     if (lostFigure.isWhite) {
//       whiteLost.push(lostFigure);
//     }
//   }

//   Board copyThis() {
//     return Board(cells: cells, blackLost: blackLost, whiteLost: whiteLost);
//   }

//   Cell getCellAt(int x, int y) {
//     return cells[y][x];
//   }

//   putNormalFigures() {
//     for (int i = 0; i < 8; i++) {
//       board[6][i] = Pawn(isWhite: true);
//       board[1][i] = Pawn(isWhite: false);
//     }

//     board[7][0] = Rook(isWhite: true);
//     board[7][7] = Rook(isWhite: true);
//     board[0][0] = Rook(isWhite: false);
//     board[0][7] = Rook(isWhite: false);

//     board[7][1] = Knight(isWhite: true);
//     board[7][6] = Knight(isWhite: true);
//     board[0][1] = Knight(isWhite: false);
//     board[0][6] = Knight(isWhite: false);

//     board[7][2] = Bishop(isWhite: true);
//     board[7][5] = Bishop(isWhite: true);
//     board[0][2] = Bishop(isWhite: false);
//     board[0][5] = Bishop(isWhite: false);

//     board[7][3] = Queen(isWhite: true);
//     board[0][3] = Queen(isWhite: false);

//     board[7][4] = King(isWhite: true);
//     board[0][4] = King(isWhite: false);
//   }
// }
