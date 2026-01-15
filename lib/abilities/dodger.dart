import 'dart:math';
import '../characters/character.dart';

mixin Dodger on Character {
  @override
  void takeDamage(int amount) {
    if (Random().nextInt(10) < 3) {
      print("💨 Увернулся!");
    } else {
      super.takeDamage(amount);
    }
  }
}
