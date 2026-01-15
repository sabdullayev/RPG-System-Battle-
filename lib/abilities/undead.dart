import '../characters/character.dart';
import 'dart:math';

mixin Undead on Character {
  @override
  void takeDamage(int amount) {
    if (Random().nextBool()) {
      print('🦴 Скелет рассыпался на части и собрался снова! (Урон 0)');
    } else {
      print('💥 Хрусть! Попадание прямо по ребрам!');
      super.takeDamage(amount);
    }
  }
}
