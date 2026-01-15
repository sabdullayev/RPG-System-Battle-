import 'dart:io';
import 'dart:convert';
import 'player_data.dart';

class GameStorage {
  final String folder = 'data';

  String getPath(String name) {
    return '$folder/$name.json';
  }

  void savePlayer(PlayerData player) {
    Directory dir = Directory(folder);
    if (!dir.existsSync()) {
      dir.createSync();
    }
    File(getPath(player.name)).writeAsStringSync(jsonEncode(player.toJson()));
    print('💾 Сохранено!');
  }

  PlayerData? loadPlayer(String name) {
    File file = File(getPath(name));
    if (!file.existsSync()) return null;

    String jsonString = file.readAsStringSync();

    return PlayerData.fromJson(jsonDecode(jsonString));
  }
}
