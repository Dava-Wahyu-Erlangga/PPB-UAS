import 'package:flutter/material.dart';
import '../services/transaction_history_service.dart';
import '../services/coins_service.dart';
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
  late String _redeemCategoryFilter;

  @override
  void initState() {
    super.initState();
    _selectedFilter = 'all';
    _redeemCategoryFilter = 'all';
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
          // User Info: Name and Points
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                const Spacer(),
                Container(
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
              ],
            ),
          ),
            // Filters: All / Setor / Redeem
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: Builder(builder: (context) {
                final all = TransactionHistoryService.getAllTransactions();
                final countAll = all.length;
                final countSetor = all.where((t) => t.transactionType == 'setor').length;
                final countRedeem = all.where((t) => t.transactionType == 'redeem').length;

                return Row(
                  children: [
                    ChoiceChip(
                      label: Text('All ($countAll)'),
                      selected: _selectedFilter == 'all',
                      selectedColor: const Color(0xFFFDD835),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: _selectedFilter == 'all' ? Colors.black : Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => setState(() {
                        _selectedFilter = 'all';
                      }),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text('Setor ($countSetor)'),
                      selected: _selectedFilter == 'setor',
                      selectedColor: const Color(0xFFFDD835),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: _selectedFilter == 'setor' ? Colors.black : Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => setState(() {
                        _selectedFilter = 'setor';
                      }),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text('Redeem ($countRedeem)'),
                      selected: _selectedFilter == 'redeem',
                      selectedColor: const Color(0xFFFDD835),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: _selectedFilter == 'redeem' ? Colors.black : Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => setState(() {
                        _selectedFilter = 'redeem';
                        _redeemCategoryFilter = 'all';
                      }),
                    ),
                  ],
                );
              }),
            ),
            // Secondary filter for Redeem categories
            if (_selectedFilter == 'redeem')
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                child: Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: _redeemCategoryFilter == 'all',
                      selectedColor: const Color(0xFFFDD835),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: _redeemCategoryFilter == 'all' ? Colors.black : Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => setState(() => _redeemCategoryFilter = 'all'),
                    ),
                    ChoiceChip(
                      label: const Text('Cash'),
                      selected: _redeemCategoryFilter == 'cash',
                      selectedColor: const Color(0xFFFDD835),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: _redeemCategoryFilter == 'cash' ? Colors.black : Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => setState(() => _redeemCategoryFilter = 'cash'),
                    ),
                    ChoiceChip(
                      label: const Text('Shopee'),
                      selected: _redeemCategoryFilter == 'shopee',
                      selectedColor: const Color(0xFFFDD835),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: _redeemCategoryFilter == 'shopee' ? Colors.black : Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => setState(() => _redeemCategoryFilter = 'shopee'),
                    ),
                    ChoiceChip(
                      label: const Text('Listrik'),
                      selected: _redeemCategoryFilter == 'electricity',
                      selectedColor: const Color(0xFFFDD835),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: _redeemCategoryFilter == 'electricity' ? Colors.black : Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => setState(() => _redeemCategoryFilter = 'electricity'),
                    ),
                  ],
                ),
              ),
          const SizedBox(height: 24),
          // Transaction List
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
      var filtered = all.where((t) => t.transactionType == _selectedFilter).toList();
      if (_selectedFilter == 'redeem' && _redeemCategoryFilter != 'all') {
        filtered = filtered.where((t) => (t.category ?? '') == _redeemCategoryFilter).toList();
      }
      return filtered;
    }
  }

  Widget _buildTransactionCard(TransactionHistory transaction) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8, offset: const Offset(0, 2)),
        ],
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
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.history, color: Colors.blue, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      transaction.formattedDate,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _transactionTypeLabel(transaction.transactionType),
                      style: const TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Item details
          if (transaction.itemName.isNotEmpty) ...[
            Text(transaction.itemName, style: const TextStyle(fontSize: 14, color: Colors.black87)),
            const SizedBox(height: 8),
          ],
          if (transaction.category != null && transaction.category!.isNotEmpty) ...[
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFDD835).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(transaction.category!.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFFFDD835))),
              ),
            ),
            const SizedBox(height: 8),
          ],
          if (transaction.details != null && transaction.details!.isNotEmpty) ...[
            Text(transaction.details!, style: const TextStyle(fontSize: 13, color: Colors.black54)),
            const SizedBox(height: 8),
          ],
          Divider(height: 1, color: Colors.black.withOpacity(0.1)),
          const SizedBox(height: 8),
          // Total Points
          Row(
            children: [
              const Text('Total Points', style: TextStyle(fontSize: 14, color: Colors.black54)),
              const Spacer(),
              Text(
                transaction.totalPointsLabel,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItemDetail(String title, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.black54, size: 20),
        const SizedBox(width: 8),
        Text(title, style: const TextStyle(fontSize: 14, color: Colors.black54)),
        const Spacer(),
        Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black)),
      ],
    );
  }

  String _transactionTypeLabel(String type) {
    switch (type) {
      case 'redeem':
        return 'Redeem';
      case 'setor':
        return 'Setor Sampah';
      default:
        return 'Transaction';
    }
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
