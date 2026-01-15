abstract class Character {
  String name;
  int health;
  int damage;

  Character(this.name, this.health, this.damage);

  void attack(Character target);

  void takeDamage(int amount) {
    health -= amount;
    if (health < 0) health = 0;
    print('$name получил $amount урона. Осталось HP: $health');
  }
}
