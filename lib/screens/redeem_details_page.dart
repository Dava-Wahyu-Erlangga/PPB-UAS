import 'package:flutter/material.dart';
import 'redeem_success_page.dart';  // Import halaman RedeemSuccessPage
import '../services/coins_service.dart';
import 'package:trash2cash/widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'setor_sampah.dart';
import 'reedem_points_page.dart';
import 'transaction_history_page.dart';

class RedeemDetailsPage extends StatefulWidget {
  final String title;
  final String points;
  final String category; // 'cash', 'shopee', 'electricity'

  const RedeemDetailsPage({
    super.key,
    required this.title,
    required this.points,
    required this.category,
  });

  @override
  _RedeemDetailsPageState createState() => _RedeemDetailsPageState();
}

class _RedeemDetailsPageState extends State<RedeemDetailsPage> {
  late TextEditingController _ewalletController;
  late TextEditingController _shopeeController;
  late TextEditingController _electricityController;

  @override
  void initState() {
    super.initState();
    _ewalletController = TextEditingController();
    _shopeeController = TextEditingController();
    _electricityController = TextEditingController();
  }

  @override
  void dispose() {
    _ewalletController.dispose();
    _shopeeController.dispose();
    _electricityController.dispose();
    super.dispose();
  }

  // Fungsi untuk mendapatkan icon dan warna berdasarkan kategori
  Map<String, dynamic> _getCategoryInfo() {
    switch (widget.category) {
      case 'cash':
        return {
          'icon': Icons.attach_money,
          'color': const Color(0xFF4CAF50),
          'title': 'Transfer Dana',
        };
      case 'shopee':
        return {
          'icon': Icons.shopping_bag,
          'color': const Color(0xFFEE4D2D),
          'title': 'Voucher Shopee',
        };
      case 'electricity':
        return {
          'icon': Icons.electric_bolt,
          'color': const Color(0xFFFFC107),
          'title': 'Voucher Listrik',
        };
      default:
        return {
          'icon': Icons.card_giftcard,
          'color': const Color(0xFF9C27B0),
          'title': 'Reward',
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    // Parse points dari string (e.g., "150 point" -> 150)
    int pointsValue = int.tryParse(widget.points.split(' ').first) ?? 0;
    var categoryInfo = _getCategoryInfo();
    Color categoryColor = categoryInfo['color'];
    IconData categoryIcon = categoryInfo['icon'];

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
          'Redeem Details',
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
                Text('${CoinsService.getTotalCoins()}', style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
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
            // Item Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [categoryColor, categoryColor.withOpacity(0.7)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: categoryColor.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(categoryIcon, color: categoryColor, size: 40),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            widget.points,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Information Section
            const Text(
              'Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),

            // Conditional Input Fields Based on Category
            if (widget.category == 'cash') ...[
              _buildInputField(
                controller: _ewalletController,
                label: 'E-Wallet / Bank Account',
                hint: 'Enter your e-wallet or bank account number',
                icon: Icons.account_balance,
              ),
              const SizedBox(height: 16),
              _buildInfoBox(
                'Please make sure your account number is correct. We will transfer the reward to this account.',
              ),
            ] else if (widget.category == 'shopee') ...[
              _buildInputField(
                controller: _shopeeController,
                label: 'Shopee Account / Phone Number',
                hint: 'Enter your Shopee account or phone number',
                icon: Icons.phone,
              ),
              const SizedBox(height: 16),
              _buildInfoBox(
                'Enter the phone number linked to your Shopee account to receive the voucher.',
              ),
            ] else if (widget.category == 'electricity') ...[
              _buildInputField(
                controller: _electricityController,
                label: 'Electricity Customer Number',
                hint: 'Enter your PLN customer number',
                icon: Icons.electric_bolt,
              ),
              const SizedBox(height: 16),
              _buildInfoBox(
                'Enter your PLN customer number to apply the discount to your account.',
              ),
            ],

            const SizedBox(height: 28),

            // Submit Button
            ElevatedButton(
              onPressed: () {
                // Validasi bahwa user memiliki cukup poin
                int currentCoins = CoinsService.getTotalCoins();
                
                // Validasi input
                bool isValid = false;
                String errorMessage = '';

                if (widget.category == 'cash' && _ewalletController.text.isEmpty) {
                  errorMessage = 'Please enter your e-wallet or bank account number';
                } else if (widget.category == 'shopee' && _shopeeController.text.isEmpty) {
                  errorMessage = 'Please enter your Shopee account or phone number';
                } else if (widget.category == 'electricity' && _electricityController.text.isEmpty) {
                  errorMessage = 'Please enter your electricity customer number';
                } else {
                  isValid = true;
                }

                if (currentCoins < pointsValue) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Your points are not enough to redeem this reward!'),
                      backgroundColor: Colors.red,
                    ),
                  );
                } else if (!isValid) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(errorMessage),
                      backgroundColor: Colors.red,
                    ),
                  );
                } else {
                  // Kurangi poin dari total
                  CoinsService.subtractCoins(pointsValue);
                  
                  // Navigate to the RedeemSuccessPage dan pass data redemption
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RedeemSuccessPage(
                        redeemItem: widget.title,
                        redeemPoints: pointsValue,
                        eWallet: _ewalletController.text,
                        shopeeAccount: _shopeeController.text,
                        electricityNumber: _electricityController.text,
                      ),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: categoryColor,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
              child: const Text(
                'Redeem Now',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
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

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.black38),
        prefixIcon: Icon(icon, color: const Color(0xFFFDD835)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.black12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.black12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFFDD835), width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      ),
    );
  }

  Widget _buildInfoBox(String message) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFDD835).withOpacity(0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFFFDD835),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.info_outline,
            color: Color(0xFFFDD835),
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.black87,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

