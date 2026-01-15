import 'dart:math';
import '../characters/character.dart';

mixin CriticalHitter on Character {
  @override
  void attack(Character target) {
    if (Random().nextInt(10) < 3) {
      print('🔥 КРИТИЧЕСКИЙ УДАР!!!');
      target.takeDamage(damage * 2);
    } else {
      print('⚔️ Обычный удар.');
      target.takeDamage(damage);
    }
  }
}
