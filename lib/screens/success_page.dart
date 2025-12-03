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
    Key? key,
    required this.jenisSampah1,
    required this.berat1,
    this.jenisSampah2,
    this.berat2,
    this.points,
    this.method,
  }) : super(key: key);

  @override
  _SuccessPageState createState() => _SuccessPageState();
}

class _SuccessPageState extends State<SuccessPage> {
  late int calculatedPoints;

  @override
  void initState() {
    super.initState();
    calculatedPoints = _calculatePointsDynamic();
    CoinsService.addCoins(calculatedPoints);
    _recordTransaction();
  }

  void _recordTransaction() {
    String itemDescription = widget.jenisSampah1;
    if (widget.jenisSampah2 != null && widget.jenisSampah2!.isNotEmpty) {
      itemDescription += ', ${widget.jenisSampah2}';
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

  int _calculatePointsDynamic() {
    int totalPoints = 0;

    // Calculate points for the first trash type
    double weight1 = TrashPoints.extractWeight(widget.berat1);
    totalPoints += TrashPoints.calculatePoints(widget.jenisSampah1, weight1);

    // Calculate points for the second trash type if it exists
    if (widget.jenisSampah2 != null && widget.berat2 != null) {
      double weight2 = TrashPoints.extractWeight(widget.berat2!);
      totalPoints += TrashPoints.calculatePoints(widget.jenisSampah2!, weight2);
    }

    return totalPoints;
  }

  Map<String, int> _getPointsBreakdown() {
    Map<String, int> breakdown = {};
    double weight1 = TrashPoints.extractWeight(widget.berat1);
    breakdown[widget.jenisSampah1] = TrashPoints.calculatePoints(widget.jenisSampah1, weight1);

    if (widget.jenisSampah2 != null && widget.berat2 != null) {
      double weight2 = TrashPoints.extractWeight(widget.berat2!);
      breakdown[widget.jenisSampah2!] = TrashPoints.calculatePoints(widget.jenisSampah2!, weight2);
    }

    return breakdown;
  }

  String _calculateTotalWeight() {
    try {
      double total = 0;

      total += TrashPoints.extractWeight(widget.berat1);
      if (widget.berat2 != null && widget.berat2!.isNotEmpty) {
        total += TrashPoints.extractWeight(widget.berat2!);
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
            _buildDetailsContainer(),
            const SizedBox(height: 24),
            _buildPointsBreakdownContainer(),
            const SizedBox(height: 24),
            Text(
              'You get $calculatedPoints Point',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            _buildFinishButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsContainer() {
    return Container(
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
    );
  }

  Widget _buildPointsBreakdownContainer() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF2CC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFDD835), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Points Breakdown',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          const SizedBox(height: 12),
          ..._getPointsBreakdown().entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    entry.key,
                    style: const TextStyle(fontSize: 13, color: Colors.black87),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '${entry.value} pts',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          const Divider(height: 16, color: Colors.black26),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$calculatedPoints Points',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFinishButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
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
    );
  }
}