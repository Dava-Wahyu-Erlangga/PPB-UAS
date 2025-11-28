/// Layanan untuk mengelola koin pengguna
class CoinsService {
  static int _totalCoins = 0;

  /// Dapatkan total koin
  static int getTotalCoins() {
    return _totalCoins;
  }

  /// Tambah koin
  static void addCoins(int amount) {
    _totalCoins += amount;
  }

  /// Kurangi koin
  static void subtractCoins(int amount) {
    _totalCoins = (_totalCoins - amount).clamp(0, double.maxFinite).toInt();
  }

  /// Reset koin (untuk testing)
  static void resetCoins() {
    _totalCoins = 0;
  }

  /// Set koin (untuk testing atau load dari database)
  static void setCoins(int amount) {
    _totalCoins = amount;
  }
}
