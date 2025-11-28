import '../models/transaction_history.dart';

class TransactionHistoryService {
  static final TransactionHistoryService _instance = TransactionHistoryService._internal();
  static final List<TransactionHistory> _transactions = [];

  TransactionHistoryService._internal();

  factory TransactionHistoryService() {
    return _instance;
  }

  // Tambah transaksi baru
  static void addTransaction(TransactionHistory transaction) {
    _transactions.add(transaction);
  }

  // Dapatkan semua transaksi (diurutkan dari terbaru)
  static List<TransactionHistory> getAllTransactions() {
    final sorted = List<TransactionHistory>.from(_transactions);
    sorted.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return sorted;
  }

  // Dapatkan transaksi berdasarkan tipe
  static List<TransactionHistory> getTransactionsByType(String type) {
    final filtered = _transactions.where((t) => t.transactionType == type).toList();
    filtered.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return filtered;
  }

  // Dapatkan transaksi hari ini
  static List<TransactionHistory> getTodayTransactions() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final filtered = _transactions
        .where((t) => t.timestamp.isAfter(today) && t.timestamp.isBefore(today.add(const Duration(days: 1))))
        .toList();
    filtered.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return filtered;
  }

  // Dapatkan statistik total
  static Map<String, int> getStatistics() {
    int totalRedeemed = 0;
    int totalSetor = 0;

    for (var transaction in _transactions) {
      if (transaction.transactionType == 'redeem') {
        totalRedeemed += transaction.coinsSpent;
      } else if (transaction.transactionType == 'setor') {
        totalSetor += transaction.rewardReceived;
      }
    }

    return {
      'totalRedeemed': totalRedeemed,
      'totalSetor': totalSetor,
    };
  }

  // Hapus semua transaksi (untuk reset)
  static void clearAllTransactions() {
    _transactions.clear();
  }

  // Dapatkan jumlah transaksi
  static int getTransactionCount() {
    return _transactions.length;
  }

  // Dapatkan total coin yang dihabiskan
  static int getTotalCoinsSpent() {
    return _transactions
        .where((t) => t.transactionType == 'redeem')
        .fold<int>(0, (sum, t) => sum + t.coinsSpent);
  }

  // Dapatkan total reward yang diterima
  static int getTotalRewardReceived() {
    return _transactions
        .where((t) => t.transactionType != 'redeem')
        .fold<int>(0, (sum, t) => sum + t.rewardReceived);
  }
}
