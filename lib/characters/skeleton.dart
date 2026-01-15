import 'package:dart_application_1/characters/character.dart';
import '../abilities/undead.dart';

class Skeleton extends Character with Undead {
  Skeleton(String name) : super(name, 80, 15);

  @override
  void attack(Character target) {
    print('💀 Скелет бьет ржавым мечом!');
    target.takeDamage(damage);
  }
}
