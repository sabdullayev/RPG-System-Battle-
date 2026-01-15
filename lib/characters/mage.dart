import 'character.dart';
import '../abilities/dodger.dart';

class Mage extends Character with Dodger {
  int mana = 100;
  Mage(String name) : super(name, 70, 20);

  @override
  void attack(Character target) {
    if (mana >= 10) {
      print('🔥✨ ФАЕРБОЛ!');
      mana -= 10;
      target.takeDamage(damage);
    } else {
      print('🪄 Бью посохом...');
      target.takeDamage(2);
    }
  }
}
