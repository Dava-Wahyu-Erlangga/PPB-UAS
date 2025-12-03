import 'package:flutter/material.dart';
import 'redeem_success_page.dart';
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
    Key? key,
    required this.title,
    required this.points,
    required this.category,
  }) : super(key: key);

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
    final int pointsValue = int.tryParse(widget.points.split(' ').first) ?? 0;
    final categoryInfo = _getCategoryInfo();
    final Color categoryColor = categoryInfo['color'];
    final IconData categoryIcon = categoryInfo['icon'];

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
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'HI Johanes',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Redeem Points',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 24),

            // Inputs based on the category selected
            _buildInputField(),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _onSubmit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFC107),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
              ),
              child: const Text('Submit', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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

  Widget _buildInputField() {
    if (widget.category == 'cash') {
      return _createTextField(_ewalletController, 'Put Your E-Wallet', 'Enter your e-wallet number', Icons.account_balance);
    } else if (widget.category == 'shopee') {
      return _createTextField(_shopeeController, 'Put Your Shopee Account', 'Enter your Shopee account number', Icons.shopping_bag);
    } else if (widget.category == 'electricity') {
      return _createTextField(_electricityController, 'Put Your Electricity Number', 'Enter your electricity number', Icons.electric_bolt);
    }
    return Container(); // Default case can be an empty container
  }

  Widget _createTextField(TextEditingController controller, String label, String hint, IconData icon) {
    return TextField(
      keyboardType: TextInputType.number,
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

  void _onSubmit() {
    final int currentCoins = CoinsService.getTotalCoins();
    final int pointsValue = int.tryParse(widget.points.split(' ').first) ?? 0;
    bool isValid = false;
    String errorMessage = '';

    if (widget.category == 'cash') {
      final val = _ewalletController.text.trim();
      if (val.isEmpty) {
        errorMessage = 'Please enter your e-wallet number';
      } else if (!RegExp(r'^0\d{11,}$').hasMatch(val)) { // adjusted regex
        errorMessage = 'E-wallet number must start with 0 and be at least 12 digits';
      } else {
        isValid = true;
      }
    } else if (widget.category == 'shopee') {
      final val = _shopeeController.text.trim();
      if (val.isEmpty) {
        errorMessage = 'Please enter your Shopee account number';
      } else if (!RegExp(r'^\d{12}$').hasMatch(val)) {
        errorMessage = 'Shopee account must be exactly 12 digits';
      } else {
        isValid = true;
      }
    } else if (widget.category == 'electricity') {
      final val = _electricityController.text.trim();
      if (val.isEmpty) {
        errorMessage = 'Please enter your electricity number';
      } else if (!RegExp(r'^0\d{11}$').hasMatch(val)) {
        errorMessage = 'Electricity number must start with 0 and be 12 digits.';
      } else {
        isValid = true;
      }
    }

    if (!isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
      );
      return;
    }

    if (currentCoins < pointsValue) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Your points are not enough to redeem this reward!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Proceed with redemption
    CoinsService.subtractCoins(pointsValue);
    final methodName = _getCategoryInfo()['title'];
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RedeemSuccessPage(
          redeemItem: widget.title,
          redeemPoints: pointsValue,
          method: methodName,
          eWallet: _ewalletController.text,
          shopeeAccount: _shopeeController.text,
          electricityNumber: _electricityController.text,
        ),
      ),
    );
  }
}