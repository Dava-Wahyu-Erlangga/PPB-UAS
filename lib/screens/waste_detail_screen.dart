import 'package:flutter/material.dart';
import 'package:trash2cash/widgets/bottom_nav_bar.dart';  // Import BottomNavBar
import 'home_screen.dart';
import 'setor_sampah.dart';
import 'reedem_points_page.dart';
import 'transaction_history_page.dart';

class WasteDetailScreen extends StatelessWidget {
  const WasteDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Sampah',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Kini Kian Merajalela!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'images/sampah1.png',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Sampah yang merajalela kini menjadi masalah serius di banyak kota, menumpuk di jalanan, sungai, dan bahkan di area publik. Kebiasaan membuang sampah sembarangan membuat lingkungan kotor dan mengganggu kesehatan masyarakat.',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 16),
            const Text(
              'Dampak Sampah',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Selain menimbulkan bau dan pemandangan yang tidak sedap, sampah juga menjadi sarang penyakit dan hewan liar. Kurangnya kesadaran dan sistem pengelolaan sampah yang efektif memperparah kondisi ini.',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 16),
            const Text(
              'Solusi',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Oleh karena itu, diperlukan aksi nyata dari pemerintah dan masyarakat untuk mengurangi, memilah, dan mendaur ulang sampah demi lingkungan yang bersih dan sehat.',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: 0,
        onHomePressed: () {},
        onSetorPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SetorSampahScreen()),
        ),
        onRedeemPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const RedeemPointsPage()),
        ),
        onHistoryPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const TransactionHistoryPage()),
        ),
      ),  // Menambahkan BottomNavBar
    );
  }
}
