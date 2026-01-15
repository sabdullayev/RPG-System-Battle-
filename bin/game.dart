import 'dart:io';
import 'package:dart_application_1/characters/character.dart';
import 'package:dart_application_1/characters/mage.dart';
import 'package:dart_application_1/characters/warrior.dart';
import 'package:dart_application_1/characters/skeleton.dart';
import 'package:dart_application_1/saves/player_data.dart';
import 'package:dart_application_1/saves/game_storage.dart';

void main() {
  GameStorage storage = GameStorage();

  String name = '';

  while (name.isEmpty) {
    print('👤 Введите логин: ');
    String? input = stdin.readLineSync();

    if (input != null && input.isNotEmpty) {
      name = input;
    } else {
      print('❌ Ошибка! Имя не может быть пустым.');
    }
  }

  PlayerData? player = storage.loadPlayer(name);

  if (player == null) {
    print('🆕 Игрок не найден. Давайте зарегистрируемся!');
    String password = '';
    while (password.isEmpty) {
      print('🔑 Придумайте пароль: ');
      String? input = stdin.readLineSync();

      if (input != null && input.isNotEmpty) {
        password = input;
      } else {
        print('❌ Ошибка! Пароль не может быть пустым.');
      }
    }

    player = PlayerData(name, 0, 0, password);
    storage.savePlayer(player);
    print('✅ Вы успешно зарегистрированы!');
  } else {
    print('👋 С возвращением, $name!');
    String inputPass = '';
    while (inputPass.isEmpty) {
      print('🔑 Введите пароль: ');
      String? input = stdin.readLineSync();

      if (input != null && input.isNotEmpty) {
        inputPass = input;
      } else {
        print('❌ Ошибка! Пароль не может быть пустым.');
      }
    }
    if (inputPass != player.password) {
      print('⛔ Пароль неверный! Доступ запрещен.');
      return; 
    }

    print(
        '📊 Твоя статистика: Побед - ${player.wins} | Поражений - ${player.losses}');
  }

  print('👉 (Нажми Enter, чтобы продолжить)');
  stdin.readLineSync();

  while (true) {
    print('❓ Какого персонажа выберешь? (1 - Воин, 2 - Маг): ');
    String? choice = stdin.readLineSync();
    Character hero;

    if (choice == '1') {
      hero = Warrior(player.name);
    } else if (choice == '2') {
      hero = Mage(player.name);
    } else {
      print('⚠️ Выбор неверный! Будет создан Воин по умолчанию.');
      hero = Warrior(player.name);
    }

    Character enemy = Skeleton('Костяной Монстр');

    print('⚔️ Бой начался! ${hero.name} против ${enemy.name}');

    print('👉 (Нажми Enter)');
    stdin.readLineSync();

    while (hero.health > 0 && enemy.health > 0) {
      hero.attack(enemy);
      if (enemy.health <= 0) {
        print('🎉 ПОБЕДА!!!');
        player.wins++;
        storage.savePlayer(player);
        break;
      }

      enemy.attack(hero);
      if (hero.health <= 0) {
        print('☠️ ПОРАЖЕНИЕ...');
        player.losses++;
        storage.savePlayer(player);
        break;
      }

      print('👉 (Нажми Enter, чтобы продолжить)');
      stdin.readLineSync();
    }

    print(
        '📊 Твоя статистика: Побед - ${player.wins} | Поражений - ${player.losses}');

    print('🔄 Хочешь продолжить сражения? (1 - Да, 2 - Нет): ');
    String? select = stdin.readLineSync();

    if (select == '2') {
      print('👋 До скорых встреч, герой!!');
      return; 
    }
  }
}
