class TransactionHistory {
  final String id;
  final String transactionType; // 'redeem', 'collect', 'setor'
  final String itemName;
  final int coinsSpent; // Jumlah coin yang digunakan
  final int rewardReceived; // Jumlah reward yang didapat (untuk setor sampah)
  final DateTime timestamp;
  final String? category; // 'cash', 'shopee', 'electricity' (untuk redeem)
  final String? details; // Detail tambahan (e-wallet, shopee account, dll)

  TransactionHistory({
    required this.id,
    required this.transactionType,
    required this.itemName,
    required this.coinsSpent,
    required this.rewardReceived,
    required this.timestamp,
    this.category,
    this.details,
  });

  // Konversi ke Map untuk penyimpanan
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'transactionType': transactionType,
      'itemName': itemName,
      'coinsSpent': coinsSpent,
      'rewardReceived': rewardReceived,
      'timestamp': timestamp.toIso8601String(),
      'category': category,
      'details': details,
    };
  }

  // Buat dari Map
  factory TransactionHistory.fromMap(Map<String, dynamic> map) {
    return TransactionHistory(
      id: map['id'],
      transactionType: map['transactionType'],
      itemName: map['itemName'],
      coinsSpent: map['coinsSpent'],
      rewardReceived: map['rewardReceived'],
      timestamp: DateTime.parse(map['timestamp']),
      category: map['category'],
      details: map['details'],
    );
  }

  // Format tanggal dan waktu untuk display
  String get formattedDate {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays == 0) {
      return '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }

  // Format tanggal lengkap
  String get fullDateTime {
    return '${timestamp.day}/${timestamp.month}/${timestamp.year} ${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
  }
}
