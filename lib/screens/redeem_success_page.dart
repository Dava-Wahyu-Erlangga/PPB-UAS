import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../services/coins_service.dart';
import '../services/transaction_history_service.dart';
import '../models/transaction_history.dart';
import 'package:trash2cash/widgets/bottom_nav_bar.dart';
import 'setor_sampah.dart';
import 'reedem_points_page.dart';
import 'transaction_history_page.dart';

class RedeemSuccessPage extends StatefulWidget {
  final String redeemItem;
  final int redeemPoints;
  final String? eWallet;
  final String? shopeeAccount;
  final String? electricityNumber;

  const RedeemSuccessPage({
    super.key,
    required this.redeemItem,
    required this.redeemPoints,
    this.eWallet,
    this.shopeeAccount,
    this.electricityNumber,
  });

  @override
  State<RedeemSuccessPage> createState() => _RedeemSuccessPageState();
}

class _RedeemSuccessPageState extends State<RedeemSuccessPage> {
  @override
  void initState() {
    super.initState();
    // Rekam transaksi
    _recordTransaction();
  }

  void _recordTransaction() {
    String details = '';
    if (widget.eWallet != null && widget.eWallet!.isNotEmpty) {
      details = 'E-Wallet: ${widget.eWallet}';
    } else if (widget.shopeeAccount != null && widget.shopeeAccount!.isNotEmpty) {
      details = 'Shopee: ${widget.shopeeAccount}';
    } else if (widget.electricityNumber != null && widget.electricityNumber!.isNotEmpty) {
      details = 'PLN: ${widget.electricityNumber}';
    }

    final transaction = TransactionHistory(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      transactionType: 'redeem',
      itemName: widget.redeemItem,
      coinsSpent: widget.redeemPoints,
      rewardReceived: 0,
      timestamp: DateTime.now(),
      category: _getCategory(),
      details: details,
    );

    TransactionHistoryService.addTransaction(transaction);
  }

  String _getCategory() {
    if (widget.eWallet != null && widget.eWallet!.isNotEmpty) {
      return 'cash';
    } else if (widget.shopeeAccount != null && widget.shopeeAccount!.isNotEmpty) {
      return 'shopee';
    } else if (widget.electricityNumber != null && widget.electricityNumber!.isNotEmpty) {
      return 'electricity';
    }
    return 'other';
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
            // Details of the redemption
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 6, offset: const Offset(0, 2)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Item Redeemed', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Text(widget.redeemItem, style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Points Used', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Text('${widget.redeemPoints} point', style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                  if (widget.eWallet != null && widget.eWallet!.isNotEmpty) ...[
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('E-Wallet', style: TextStyle(fontSize: 16)),
                        Text(widget.eWallet!, style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                  ],
                  if (widget.shopeeAccount != null && widget.shopeeAccount!.isNotEmpty) ...[
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Shopee Account', style: TextStyle(fontSize: 16)),
                        Text(widget.shopeeAccount!, style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                  ],
                  if (widget.electricityNumber != null && widget.electricityNumber!.isNotEmpty) ...[
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Electricity Number', style: TextStyle(fontSize: 16)),
                        Text(widget.electricityNumber!, style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Points used
            Text(
              'Points Used: ${widget.redeemPoints}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            // Button for finishing
            ElevatedButton(
              onPressed: () {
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
      bottomNavigationBar: BottomNavBar(
        selectedIndex: 2,
        onHomePressed: () => Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
          (route) => false,
        ),
        onSetorPressed: () => Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const SetorSampahScreen()),
          (route) => false,
        ),
        onRedeemPressed: () => Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const RedeemPointsPage()),
          (route) => false,
        ),
        onHistoryPressed: () => Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const TransactionHistoryPage()),
          (route) => false,
        ),
      ),
    );
  }
}
