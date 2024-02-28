abstract class ChessPiece {
  final ChessPieceType type;
  final bool isWhite;
  final String imagePath;

  ChessPiece({
    required this.type,
    required this.isWhite,
    required this.imagePath,
  });
}

enum ChessPieceType {
  rook,
  knight,
  bishop,
  queen,
  king,
  pawn,
}

// Concrete implementation for Rook
class Rook extends ChessPiece {
  Rook({required bool isWhite})
      : super(
          type: ChessPieceType.rook,
          isWhite: isWhite,
          imagePath:
              isWhite ? 'assets/images/w_rook.png' : 'assets/images/b_rook.png',
        );
}

// Concrete implementation for Knight
class Knight extends ChessPiece {
  Knight({required bool isWhite})
      : super(
          type: ChessPieceType.knight,
          isWhite: isWhite,
          imagePath: isWhite
              ? 'assets/images/w_knight.png'
              : 'assets/images/b_knight.png',
        );
}

// Concrete implementation for Bishop
class Bishop extends ChessPiece {
  Bishop({required bool isWhite})
      : super(
          type: ChessPieceType.bishop,
          isWhite: isWhite,
          imagePath: isWhite
              ? 'assets/images/w_bishop.png'
              : 'assets/images/b_bishop.png',
        );
}

// Concrete implementation for Queen
class Queen extends ChessPiece {
  Queen({required bool isWhite})
      : super(
          type: ChessPieceType.queen,
          isWhite: isWhite,
          imagePath: isWhite
              ? 'assets/images/w_queen.png'
              : 'assets/images/b_queen.png',
        );
}

// Concrete implementation for King
class King extends ChessPiece {
  King({required bool isWhite})
      : super(
          type: ChessPieceType.king,
          isWhite: isWhite,
          imagePath:
              isWhite ? 'assets/images/w_king.png' : 'assets/images/b_king.png',
        );
}

// Concrete implementation for Pawn
class Pawn extends ChessPiece {
  Pawn({required bool isWhite})
      : super(
          type: ChessPieceType.pawn,
          isWhite: isWhite,
          imagePath:
              isWhite ? 'assets/images/w_pawn.png' : 'assets/images/b_pawn.png',
        );
}
