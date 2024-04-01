import 'dart:math';

String generateSixDigitNumber() {
  var rng = new Random();
  var number = '';
  for (var i = 0; i < 6; i++) {
    number += rng.nextInt(10).toString(); // Generate numbers between 0-9
  }
  return number;
}
