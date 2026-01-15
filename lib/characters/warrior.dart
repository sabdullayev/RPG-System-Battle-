import 'character.dart';
import '../abilities/critical_hitter.dart';

class Warrior extends Character with CriticalHitter{
  Warrior(String name) : super(name, 100, 15);
}
