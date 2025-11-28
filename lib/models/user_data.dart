class UserData {
  static const String _coinsKey = 'user_coins';
  int coins;

  UserData({this.coins = 0});

  // Tambah koin
  void addCoins(int amount) {
    coins += amount;
  }

  // Kurangi koin
  void subtractCoins(int amount) {
    coins = (coins - amount).clamp(0, double.maxFinite).toInt();
  }

  // Convert ke JSON
  Map<String, dynamic> toJson() {
    return {
      'coins': coins,
    };
  }

  // Create dari JSON
  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      coins: json['coins'] ?? 0,
    );
  }
}
