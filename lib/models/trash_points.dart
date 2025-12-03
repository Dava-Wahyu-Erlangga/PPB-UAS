class TrashPoints {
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

  static const Map<String, String> displayNames = {
    'paper': 'Kertas',
    'bottle': 'Botol',
    'trash': 'Sampah',
    'cardboard': 'Kardus',
    'glass': 'Kaca',
    'aluminum': 'Aluminium',
    'plastic film': 'Plastik Film',
    'plastic': 'Plastik',
  };

  static List<MapEntry<String, String>> getAvailableTypes() {
    return displayNames.entries.toList();
  }

  static int pointsPerKgForKey(String key) {
    return trashPointsMap[key.toLowerCase()] ?? 0;
  }

  // Get English key from Indonesian display name
  static String getKeyFromDisplayName(String displayName) {
    final normalizedInput = displayName.toLowerCase().trim();
    for (var entry in displayNames.entries) {
      if (entry.value.toLowerCase() == normalizedInput) {
        return entry.key;
      }
    }
    // If not found in displayNames, assume it's already an English key
    return normalizedInput;
  }

  static int calculatePoints(String trashType, double weight) {
    // Get the English key from the trash type (which could be Indonesian name or English key)
    String key = getKeyFromDisplayName(trashType);
    
    // Look up points using the key
    int pointsPerKg = trashPointsMap[key] ?? 0;
    
    // If still 0, try contains as fallback
    if (pointsPerKg == 0) {
      pointsPerKg = trashPointsMap.entries.firstWhere(
        (entry) => key.contains(entry.key),
        orElse: () => MapEntry('', 0),
      ).value;
    }
    
    // Default to 10 if not found
    if (pointsPerKg == 0) {
      pointsPerKg = 10;
    }
    
    return (pointsPerKg * weight).toInt();
  }

  static double extractWeight(String weightString) {
    String cleanedString = weightString.replaceAll(RegExp(r'[^0-9.]'), '');
    return cleanedString.isNotEmpty ? double.tryParse(cleanedString) ?? 0 : 0;
  }
}