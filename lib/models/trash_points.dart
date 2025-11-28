class TrashPoints {
  // Mapping jenis sampah dengan poin per kg
  static const Map<String, int> trashPointsMap = {
    'paper': 25,
    'bottle': 15,
    'trash': 20,
    'cardboard': 10,
    'glass': 13,
    'aluminum': 17,
    'plastic film': 5,
    'plastic': 5,
  };

  // Fungsi untuk menghitung poin berdasarkan jenis dan berat sampah
  static int calculatePoints(String trashType, double weight) {
    String normalizedType = trashType.toLowerCase();
    
    // Cari poin per kg untuk jenis sampah
    int pointsPerKg = 0;
    trashPointsMap.forEach((key, value) {
      if (normalizedType.contains(key)) {
        pointsPerKg = value;
      }
    });

    // Jika tidak ditemukan, gunakan default 10 poin per kg
    if (pointsPerKg == 0) {
      pointsPerKg = 10;
    }

    // Hitung total poin
    return (pointsPerKg * weight).toInt();
  }

  // Fungsi untuk ekstrak angka dari string berat
  static double extractWeight(String weightString) {
    try {
      String cleanedString = weightString.replaceAll(RegExp(r'[^0-9.]'), '');
      if (cleanedString.isNotEmpty) {
        return double.parse(cleanedString);
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }
}
