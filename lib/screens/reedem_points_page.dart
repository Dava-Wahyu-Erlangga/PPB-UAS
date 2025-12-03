import 'package:flutter/material.dart';
import 'redeem_details_page.dart';
import '../services/coins_service.dart';
import '../widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'setor_sampah.dart';
import 'transaction_history_page.dart';

class RedeemItem {
  final String title;
  final String points;
  final String category;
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
        title: 'Voucher 5% Listrik',
        points: '150 point',
        category: 'electricity',
        icon: Icons.electric_bolt,
        color: const Color(0xFFFFC107),
      ),
      RedeemItem(
        title: 'Voucher 10% Listrik',
        points: '250 point',
        category: 'electricity',
        icon: Icons.electric_bolt,
        color: const Color(0xFFFFC107),
      ),
    ];

    Map<String, List<RedeemItem>> groupedItems = {};
    for (var item in redeemItems) {
      if (!groupedItems.containsKey(item.category)) {
        groupedItems[item.category] = [];
      }
      groupedItems[item.category]!.add(item);
    }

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
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF2CC),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.monetization_on, color: Colors.amber),
                  const SizedBox(width: 8),
                  Text(
                    '${CoinsService.getTotalCoins()}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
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
            if (groupedItems['cash'] != null) ...[
              _buildCategoryHeader('Transfer Dana', Icons.attach_money, const Color(0xFF4CAF50)),
              const SizedBox(height: 12),
              _buildRedeemList(context, groupedItems['cash']!),
              const SizedBox(height: 24),
            ],
            if (groupedItems['shopee'] != null) ...[
              _buildCategoryHeader('Voucher Shopee', Icons.shopping_bag, const Color(0xFFEE4D2D)),
              const SizedBox(height: 12),
              _buildRedeemList(context, groupedItems['shopee']!),
              const SizedBox(height: 24),
            ],
            if (groupedItems['electricity'] != null) ...[
              _buildCategoryHeader('Voucher Listrik', Icons.electric_bolt, const Color(0xFFFFC107)),
              const SizedBox(height: 12),
              _buildRedeemList(context, groupedItems['electricity']!),
              const SizedBox(height: 24),
            ],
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

  static Widget _buildCategoryHeader(String title, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  static Widget _buildRedeemList(BuildContext context, List<RedeemItem> items) {
    return Column(
      children: items.map((item) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        child: _buildRedeemListItem(context, item),
      )).toList(),
    );
  }

  static Widget _buildRedeemListItem(BuildContext context, RedeemItem item) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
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
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0,2)),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: item.color,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(item.icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black), maxLines: 2, overflow: TextOverflow.ellipsis,),
                    const SizedBox(height: 6),
                    Text(item.points, style: TextStyle(fontSize: 13, color: item.color)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.black26),
            ],
          ),
        ),
      ),
    );
  }
}
