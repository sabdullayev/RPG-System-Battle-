class PlayerData {
  String name;
  int wins;
  int losses;
  String password;

  PlayerData(this.name, this.wins, this.losses, this.password);

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'wins': wins,
      'losses': losses,
      'password': password
    };
  }

  factory PlayerData.fromJson(Map<String, dynamic> json) {
    return PlayerData(
      json['name'],
      json['wins'],
      json['losses'],
      json['password'],
    );
  }
}
