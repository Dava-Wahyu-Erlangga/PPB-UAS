import 'package:flutter/material.dart';
import 'redeem_details_page.dart';  // Import halaman RedeemDetailsPage
import '../services/coins_service.dart';
import '../widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'setor_sampah.dart';
import 'transaction_history_page.dart';

class RedeemItem {
  final String title;
  final String points;
  final String category; // 'cash', 'shopee', 'electricity'
  final IconData icon;
  final Color color;

  RedeemItem({
    required this.title,
    required this.points,
    required this.category,
    required this.icon,
    required this.color,
  });
}

class RedeemPointsPage extends StatelessWidget {
  const RedeemPointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<RedeemItem> redeemItems = [
      RedeemItem(
        title: 'Cash Rp. 50,000',
        points: '150 point',
        category: 'cash',
        icon: Icons.attach_money,
        color: const Color(0xFF4CAF50),
      ),
      RedeemItem(
        title: 'Cash Rp. 100,000',
        points: '250 point',
        category: 'cash',
        icon: Icons.attach_money,
        color: const Color(0xFF4CAF50),
      ),
      RedeemItem(
        title: 'Cash Rp. 500,000',
        points: '700 point',
        category: 'cash',
        icon: Icons.attach_money,
        color: const Color(0xFF4CAF50),
      ),
      RedeemItem(
        title: 'Cash Rp. 1,000,000',
        points: '1500 point',
        category: 'cash',
        icon: Icons.attach_money,
        color: const Color(0xFF4CAF50),
      ),
      RedeemItem(
        title: 'Voucher 5% Shopee',
        points: '150 point',
        category: 'shopee',
        icon: Icons.shopping_bag,
        color: const Color(0xFFEE4D2D),
      ),
      RedeemItem(
        title: 'Voucher 10% Shopee',
        points: '250 point',
        category: 'shopee',
        icon: Icons.shopping_bag,
        color: const Color(0xFFEE4D2D),
      ),
      RedeemItem(
        title: 'Voucher 5% Electricity',
        points: '150 point',
        category: 'electricity',
        icon: Icons.electric_bolt,
        color: const Color(0xFFFFC107),
      ),
      RedeemItem(
        title: 'Voucher 10% Electricity',
        points: '250 point',
        category: 'electricity',
        icon: Icons.electric_bolt,
        color: const Color(0xFFFFC107),
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Redeem Points',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                const Icon(Icons.monetization_on_outlined, color: Colors.black),
                const SizedBox(width: 4),
                Text(
                  '${CoinsService.getTotalCoins()}',
                  style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose Your Reward',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Select an item to redeem with your points',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 24),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.9,
              ),
              itemCount: redeemItems.length,
              itemBuilder: (context, index) {
                return _buildRedeemCard(context, redeemItems[index]);
              },
            ),
            const SizedBox(height: 24),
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
        onSetorPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SetorSampahScreen()),
        ),
        onRedeemPressed: () {},
        onHistoryPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const TransactionHistoryPage()),
        ),
      ),
    );
  }

  Widget _buildRedeemCard(BuildContext context, RedeemItem item) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RedeemDetailsPage(
              title: item.title,
              points: item.points,
              category: item.category,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Background gradient hint
            Positioned(
              top: -10,
              right: -10,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: item.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(40),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: item.color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      item.icon,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Title
                  Expanded(
                    child: Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Points
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: item.color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      item.points,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: item.color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
