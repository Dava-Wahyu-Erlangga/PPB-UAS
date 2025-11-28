import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../models/trash_points.dart';
import '../services/coins_service.dart';
import '../services/transaction_history_service.dart';
import '../models/transaction_history.dart';

class SuccessPage extends StatefulWidget {
  final String jenisSampah1;
  final String berat1;
  final String? jenisSampah2;
  final String? berat2;
  final int? points;
  final String? method;

  const SuccessPage({
    super.key,
    required this.jenisSampah1,
    required this.berat1,
    this.jenisSampah2,
    this.berat2,
    this.points,
    this.method,
  });

  @override
  _SuccessPageState createState() => _SuccessPageState();
}

class _SuccessPageState extends State<SuccessPage> {
  late int calculatedPoints;

  @override
  void initState() {
    super.initState();
    // Hitung poin berdasarkan jenis dan berat sampah
    calculatedPoints = _calculatePointsDynamic();
    // Tambahkan poin ke layanan
    CoinsService.addCoins(calculatedPoints);
    // Rekam transaksi
    _recordTransaction();
  }

  void _recordTransaction() {
    String itemDescription = widget.jenisSampah1;
    if (widget.jenisSampah2 != null && widget.jenisSampah2!.isNotEmpty) {
      itemDescription = '${widget.jenisSampah1}, ${widget.jenisSampah2}';
    }

    String details = 'Weight: ${_calculateTotalWeight()}, Method: ${widget.method ?? 'Not specified'}';

    final transaction = TransactionHistory(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      transactionType: 'setor',
      itemName: itemDescription,
      coinsSpent: 0,
      rewardReceived: calculatedPoints,
      timestamp: DateTime.now(),
      details: details,
    );

    TransactionHistoryService.addTransaction(transaction);
  }

  // Method untuk menghitung poin secara dinamis berdasarkan guide information
  int _calculatePointsDynamic() {
    int totalPoints = 0;

    // Hitung poin untuk sampah pertama
    double weight1 = TrashPoints.extractWeight(widget.berat1);
    int points1 = TrashPoints.calculatePoints(widget.jenisSampah1, weight1);
    totalPoints += points1;

    // Hitung poin untuk sampah kedua jika ada
    if (widget.jenisSampah2 != null && widget.berat2 != null) {
      double weight2 = TrashPoints.extractWeight(widget.berat2!);
      int points2 = TrashPoints.calculatePoints(widget.jenisSampah2!, weight2);
      totalPoints += points2;
    }

    return totalPoints;
  }

  // Method untuk menghitung total berat
  String _calculateTotalWeight() {
    try {
      double total = 0;
      
      // Parse berat1
      String weight1Str = widget.berat1.replaceAll(RegExp(r'[^0-9.]'), '');
      if (weight1Str.isNotEmpty) {
        total += double.parse(weight1Str);
      }
      
      // Parse berat2 jika ada
      if (widget.berat2 != null && widget.berat2!.isNotEmpty) {
        String weight2Str = widget.berat2!.replaceAll(RegExp(r'[^0-9.]'), '');
        if (weight2Str.isNotEmpty) {
          total += double.parse(weight2Str);
        }
      }
      
      return '$total Kg';
    } catch (e) {
      return '0 Kg';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'HI Johannes',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                const Icon(Icons.monetization_on_outlined, color: Colors.black),
                const SizedBox(width: 4),
                Text('${CoinsService.getTotalCoins()}', style: const TextStyle(color: Colors.black)),
              ],
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Verification',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            // Icon for verification
            Center(
              child: Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 100,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Success',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            // Details of the trash collection
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(widget.jenisSampah1, style: const TextStyle(fontSize: 16)),
                      Text(widget.berat1, style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                  if (widget.jenisSampah2 != null && widget.berat2 != null) ...[
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(widget.jenisSampah2!, style: const TextStyle(fontSize: 16)),
                        Text(widget.berat2!, style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                  ],
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Text(
                        _calculateTotalWeight(),
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  if (widget.method != null) ...[
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Metode Pengantaran', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Text(widget.method!, style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Points for the user
            Text(
              'You get $calculatedPoints Point',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            // Button for finishing
            ElevatedButton(
              onPressed: () {
                // Action when Finish is clicked
                // Kembali ke halaman dashboard (HomeScreen)
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFDD835),
                foregroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Finish'),
            ),
          ],
        ),
      ),
    );
  }
}
