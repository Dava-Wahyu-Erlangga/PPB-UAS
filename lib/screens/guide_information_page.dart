import 'package:flutter/material.dart';
import 'package:trash2cash/widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'setor_sampah.dart';
import 'reedem_points_page.dart';
import 'transaction_history_page.dart';

class GuideInformationPage extends StatelessWidget {
  const GuideInformationPage({super.key});

  @override
  Widget build(BuildContext context) {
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
          'Guide Information',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Trash Value Section
            _buildGuideSection(
              title: 'Nilai Sampah Per Kilogram',
              icon: Icons.recycling,
              description: 'Tabel nilai poin untuk setiap jenis sampah',
              isTrashValue: true,
              trashItems: [
                ('Paper', '25 point'),
                ('Bottle', '15 point'),
                ('Trash', '20 point'),
                ('Cardboard', '10 point'),
                ('Glass', '13 point'),
                ('Aluminum', '17 point'),
                ('Plastic Film', '5 point'),
                ('Plastic', '5 point'),
              ],
            ),
            const SizedBox(height: 24),

            // Setor Sampah Section
            _buildGuideSection(
              title: 'Cara Setor Sampah',
              icon: Icons.delete_outline,
              description: 'Langkah-langkah menyetor sampah di Trash2Cash',
              steps: [
                'Tekan tombol "Setor Sampah" di halaman utama',
                'Ambil foto sampah Anda menggunakan kamera',
                'Isi informasi jenis dan berat sampah',
                'Pilih metode pengiriman (Direct Delivery atau Pick Up By Staff)',
                'Selesaikan proses sesuai metode yang dipilih',
                'Dapatkan poin reward',
              ],
            ),
            const SizedBox(height: 24),

            // Direct Delivery Section
            _buildGuideSection(
              title: 'Direct Delivery',
              icon: Icons.local_shipping_outlined,
              description: 'Antar sampah langsung ke bank sampah',
              steps: [
                'Pilih metode "Direct Delivery" di form',
                'Lihat lokasi bank sampah di peta',
                'Catat alamat yang ditampilkan',
                'Antar sampah ke lokasi bank sampah',
                'Scan QR code di lokasi',
                'Centang checkbox ketika selesai',
                'Verifikasi akan langsung ditampilkan',
              ],
            ),
            const SizedBox(height: 24),

            // Pick Up By Staff Section
            _buildGuideSection(
              title: 'Pick Up By Staff',
              icon: Icons.person_outline,
              description: 'Biarkan staff kami yang mengambil sampah Anda',
              steps: [
                'Pilih metode "Pick Up By Staff" di form',
                'Masukkan alamat lengkap Anda di form',
                'Tekan tombol "Validasi Alamat"',
                'Tunggu hingga alamat tervalidasi',
                'Scan QR code untuk konfirmasi',
                'Centang checkbox ketika staff telah mengambil sampah',
                'Verifikasi akan langsung ditampilkan',
              ],
            ),
            const SizedBox(height: 24),

            // Points & Rewards Section
            _buildGuideSection(
              title: 'Poin & Reward',
              icon: Icons.monetization_on_outlined,
              description: 'Cara mendapatkan dan menggunakan poin',
              steps: [
                'Setiap sampah yang disetor akan mendapat poin',
                'Poin dapat dilihat di halaman profil',
                'Poin dapat ditukarkan dengan reward',
                'Semakin banyak sampah, semakin banyak poin',
                'Reward bisa berupa voucher atau produk',
              ],
            ),
            const SizedBox(height: 24),

            // Tips Section
            _buildGuideSection(
              title: 'Tips Penting',
              icon: Icons.lightbulb_outline,
              description: 'Tips untuk pengalaman terbaik',
              steps: [
                'Pastikan foto sampah jelas dan terlihat',
                'Jenis sampah harus terisi dengan lengkap',
                'Berat sampah diisi dengan akurat',
                'Pastikan koneksi internet stabil',
                'Alamat yang dimasukkan harus jelas dan lengkap',
                'Scan QR code dengan benar sebelum submit',
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: 0,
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
        onHistoryPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const TransactionHistoryPage()),
        ),
      ),
    );
  }

  Widget _buildGuideSection({
    required String title,
    required IconData icon,
    required String description,
    List<String>? steps,
    bool isTrashValue = false,
    List<(String, String)>? trashItems,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header dengan icon dan title
          Row(
            children: [
              Icon(
                icon,
                color: const Color(0xFFFDD835),
                size: 32,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 12),

          // Content
          if (isTrashValue && trashItems != null) ...[
            Column(
              children: List.generate(
                trashItems.length,
                (index) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        trashItems[index].$1,
                        style: const TextStyle(fontSize: 16, color: Colors.black87),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFEB3B),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          trashItems[index].$2,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ] else if (steps != null) ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(
                steps.length,
                (index) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFDD835),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            steps[index],
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
