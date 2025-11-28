import 'package:flutter/material.dart';
import 'success_page.dart';  // Import halaman SuccessPage
import 'package:trash2cash/widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'setor_sampah.dart';
import 'reedem_points_page.dart';
import 'transaction_history_page.dart';

class DirectDeliveryPage extends StatefulWidget {
  final String jenisSampah;
  final String berat;
  final String method;

  const DirectDeliveryPage({
    super.key,
    required this.jenisSampah,
    required this.berat,
    required this.method,
  });

  @override
  _DirectDeliveryPageState createState() => _DirectDeliveryPageState();
}

class _DirectDeliveryPageState extends State<DirectDeliveryPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isChecked = false; // Menyimpan status checkbox

  // Gambar statis yang akan digunakan sebagai pengganti Google Maps
  final String _imagePath = 'images/maps.jpeg'; // Ganti dengan path gambar Anda

  // Gambar QR code
  final String _qrCodeImage = 'images/qr.jpg'; // Ganti dengan path QR Code Anda

  // Alamat statis yang ditampilkan
  final String _address = 'Jl. Kelapa 2, Bank Sampah, Jakarta';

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
          'Direct Delivery',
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
            // Menampilkan gambar statis sebagai pengganti Google Maps
            Center(
              child: SizedBox(
                height: 250,
                child: Image.asset(
                  _imagePath,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Menampilkan informasi pengantaran
            const Text(
              'Direct Delivery',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),
            // Menampilkan data yang diterima dari form
            Text(
              'Jenis Sampah: ${widget.jenisSampah}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Berat: ${widget.berat}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            // Menampilkan alamat statis
            const Text(
              'Go To Location',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // Menampilkan alamat secara statis
            Text(
              _address, // Alamat statis
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            // Menampilkan QR Code
            Center(
              child: SizedBox(
                height: 150,
                width: 150,
                child: Image.asset(
                  _qrCodeImage, // Gambar QR Code
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Checkbox untuk validasi
            Row(
              children: [
                Checkbox(
                  value: _isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      _isChecked = value ?? false;
                    });
                  },
                ),
                const Text(
                  'I have delivered the trash',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Tombol Finish yang hanya aktif jika checkbox dicentang
            ElevatedButton(
              onPressed: _isChecked
                  ? () {
                      // Navigasi ke halaman SuccessPage dengan data yang diteruskan
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SuccessPage(
                            jenisSampah1: widget.jenisSampah,
                            berat1: widget.berat,
                            method: widget.method,     // Kirim method
                          ),
                        ),
                      );
                    }
                  : null, // Tombol hanya aktif jika checkbox dicentang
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
         selectedIndex: 1,
         onHomePressed: () => Navigator.pushAndRemoveUntil(
           context,
           MaterialPageRoute(builder: (context) => const HomeScreen()),
           (route) => false,
         ),
         onSetorPressed: () {},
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
}
