import 'package:flutter/material.dart';
import 'package:trash2cash/widgets/bottom_nav_bar.dart';  // Import BottomNavBar
import 'home_screen.dart';
import 'setor_sampah.dart';
import 'reedem_points_page.dart';
import 'transaction_history_page.dart';

class WasteDetailScreen2 extends StatelessWidget {
  const WasteDetailScreen2({super.key});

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
          'Inovasi',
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
              'Bank Sampah di Masyarakat',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'images/sampah2.png',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Inovasi bank sampah hadir sebagai solusi kreatif untuk mengatasi masalah sampah sekaligus meningkatkan kesadaran masyarakat akan pentingnya lingkungan. Melalui sistem ini, warga dapat menabung sampah yang masih bernilai ekonomi, seperti plastik, kertas, atau botol, dan menukarkannya dengan saldo atau hadiah. Konsep ini tidak hanya mengurangi volume sampah di lingkungan, tetapi juga mendorong partisipasi aktif masyarakat dalam menjaga kebersihan. Beberapa bank sampah modern bahkan memanfaatkan aplikasi digital untuk mempermudah pencatatan dan transaksi. ',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 16),
            const Text(
              'Manfaat Bank Sampah',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Manfaat dari bank sampah meliputi pengurangan sampah di lingkungan, peningkatan kesadaran lingkungan di kalangan masyarakat, serta potensi ekonomi dari sampah yang dikumpulkan. Selain itu, bank sampah juga dapat menciptakan lapangan kerja baru dan mendukung program daur ulang yang lebih luas.',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 16),
            const Text(
              'Implementasi',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Implementasi bank sampah memerlukan dukungan dari berbagai pihak, termasuk pemerintah, komunitas lokal, dan sektor swasta. Edukasi dan sosialisasi kepada masyarakat sangat penting untuk memastikan partisipasi aktif. Selain itu, infrastruktur yang memadai, seperti lokasi pengumpulan dan sistem pencatatan yang efisien, juga diperlukan untuk keberhasilan program ini.',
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
