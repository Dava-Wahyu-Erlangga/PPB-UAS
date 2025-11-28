import 'package:flutter/material.dart';
import '../services/transaction_history_service.dart';
import '../models/transaction_history.dart';
import '../widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'setor_sampah.dart';
import 'reedem_points_page.dart';

class TransactionHistoryPage extends StatefulWidget {
  const TransactionHistoryPage({Key? key}) : super(key: key);

  @override
  State<TransactionHistoryPage> createState() => _TransactionHistoryPageState();
}

class _TransactionHistoryPageState extends State<TransactionHistoryPage> {
  late String _selectedFilter;

  @override
  void initState() {
    super.initState();
    _selectedFilter = 'all';
  }

  @override
  Widget build(BuildContext context) {
    List<TransactionHistory> transactions = _getFilteredTransactions();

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
          'Transaction History',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),
      body: Column(
        children: [
          _buildStatisticsSection(),
          const SizedBox(height: 16),
          _buildFilterTabs(),
          const SizedBox(height: 16),
          Expanded(
            child: transactions.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: transactions.length,
                    itemBuilder: (context, index) {
                      return _buildTransactionCard(transactions[index]);
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: 3,
        onHomePressed: () => Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
          (route) => false,
        ),
        onSetorPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SetorSampahScreen()),
        ),
        onRedeemPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const RedeemPointsPage()),
        ),
        onHistoryPressed: () {},
      ),
    );
  }

  List<TransactionHistory> _getFilteredTransactions() {
    List<TransactionHistory> all = TransactionHistoryService.getAllTransactions();
    if (_selectedFilter == 'all') {
      return all;
    } else {
      return all.where((t) => t.transactionType == _selectedFilter).toList();
    }
  }

  Widget _buildStatisticsSection() {
    var stats = TransactionHistoryService.getStatistics();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard('Total Redeemed', '${stats['totalRedeemed']}', Icons.card_giftcard, const Color(0xFFE74C3C)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard('Total Setor', '${stats['totalSetor']}', Icons.delete_sweep, const Color(0xFF3498DB)),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildFilterTabs() {
    final filters = [
      ('all', 'All', Icons.list),
      ('redeem', 'Redeem', Icons.card_giftcard),
      ('setor', 'Setor', Icons.delete_sweep),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: filters.map((filter) {
          bool isSelected = _selectedFilter == filter.$1;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              selected: isSelected,
              onSelected: (selected) => setState(() => _selectedFilter = filter.$1),
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(filter.$3, size: 16, color: isSelected ? Colors.white : Colors.black54),
                  const SizedBox(width: 6),
                  Text(filter.$2),
                ],
              ),
              backgroundColor: Colors.white,
              selectedColor: const Color(0xFFFDD835),
              labelStyle: TextStyle(
                color: isSelected ? Colors.black : Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTransactionCard(TransactionHistory transaction) {
    Color getTransactionColor() {
      switch (transaction.transactionType) {
        case 'redeem':
          return const Color(0xFFE74C3C);
        case 'setor':
          return const Color(0xFF3498DB);
        default:
          return const Color(0xFF95A5A6);
      }
    }

    IconData getTransactionIcon() {
      switch (transaction.transactionType) {
        case 'redeem':
          return Icons.card_giftcard;
        case 'setor':
          return Icons.delete_sweep;
        default:
          return Icons.receipt;
      }
    }

    String getTransactionLabel() {
      switch (transaction.transactionType) {
        case 'redeem':
          return 'Redeem';
        case 'setor':
          return 'Setor Sampah';
        default:
          return 'Transaction';
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: getTransactionColor().withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(getTransactionIcon(), color: getTransactionColor(), size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      getTransactionLabel(),
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87),
                    ),
                    Text(
                      transaction.formattedDate,
                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: getTransactionColor().withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  transaction.transactionType == 'redeem' ? '-${transaction.coinsSpent}' : '+${transaction.rewardReceived}',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: getTransactionColor()),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(height: 1, color: Colors.black.withOpacity(0.1)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Item', style: TextStyle(fontSize: 12, color: Colors.black54, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 4),
                  Text(transaction.itemName, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
                ],
              ),
              if (transaction.category != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDD835).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    transaction.category!.toUpperCase(),
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFFDD835)),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (transaction.transactionType == 'redeem')
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Coins Used', style: TextStyle(fontSize: 12, color: Colors.black54)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.monetization_on_outlined, size: 16, color: Colors.black87),
                        const SizedBox(width: 4),
                        Text('${transaction.coinsSpent}',
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Reward', style: TextStyle(fontSize: 12, color: Colors.black54)),
                    const SizedBox(height: 4),
                    Text(transaction.itemName,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
                  ],
                ),
              ],
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Reward Earned', style: TextStyle(fontSize: 12, color: Colors.black54)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.monetization_on_outlined, size: 16, color: Colors.black87),
                        const SizedBox(width: 4),
                        Text('+${transaction.rewardReceived}',
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Full Date & Time', style: TextStyle(fontSize: 12, color: Colors.black54)),
                    const SizedBox(height: 4),
                    Text(transaction.fullDateTime,
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87)),
                  ],
                ),
              ],
            ),
          if (transaction.details != null && transaction.details!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.black.withOpacity(0.02), borderRadius: BorderRadius.circular(8)),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 16, color: Colors.black54),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Details: ${transaction.details}',
                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history, size: 64, color: Colors.black.withOpacity(0.2)),
          const SizedBox(height: 16),
          Text('No Transaction History',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black.withOpacity(0.6))),
          const SizedBox(height: 8),
          Text('Your transactions will appear here',
              style: TextStyle(fontSize: 14, color: Colors.black.withOpacity(0.4))),
        ],
      ),
    );
  }
}
