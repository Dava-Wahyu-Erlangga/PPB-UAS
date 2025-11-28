import 'package:flutter/material.dart';
import 'success_page.dart';
import 'package:trash2cash/widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'setor_sampah.dart';
import 'reedem_points_page.dart';
import 'transaction_history_page.dart';

class PickupByStaffPage extends StatefulWidget {
  final String jenisSampah;
  final String berat;
  final String method;

  const PickupByStaffPage({
    super.key,
    required this.jenisSampah,
    required this.berat,
    required this.method,
  });

  @override
  _PickupByStaffPageState createState() => _PickupByStaffPageState();
}

class _PickupByStaffPageState extends State<PickupByStaffPage> {
  final TextEditingController _addressController = TextEditingController();
  bool _isAddressValidated = false;
  bool _isChecked = false;
  
  // Gambar statis yang akan digunakan sebagai pengganti Google Maps
  final String _imagePath = 'images/maps.jpeg';

  // Gambar QR code
  final String _qrCodeImage = 'images/qr.jpg';

  // Fungsi untuk validasi alamat
  void _validateAddress() {
    if (_addressController.text.isNotEmpty && _addressController.text.length >= 10) {
      setState(() {
        _isAddressValidated = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Alamat berhasil divalidasi')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harap masukkan alamat dengan minimal 10 karakter')),
      );
    }
  }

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
          'Pick Up By Staff',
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
              'Pick Up By Staff',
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
            // Input alamat
            const Text(
              'Enter Your Address',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _addressController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Masukkan alamat lengkap Anda',
                filled: true,
                fillColor: Colors.white,
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                enabled: !_isAddressValidated,
              ),
            ),
            const SizedBox(height: 16),
            // Tombol validasi alamat
            ElevatedButton(
              onPressed: _isAddressValidated ? null : _validateAddress,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFDD835),
                foregroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                _isAddressValidated ? 'Alamat Sudah Divalidasi' : 'Validasi Alamat',
              ),
            ),
            const SizedBox(height: 24),
            // Menampilkan QR Code jika alamat sudah divalidasi
            if (_isAddressValidated) ...[
              const Divider(),
              const SizedBox(height: 16),
              const Text(
                'QR Code',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Center(
                child: SizedBox(
                  height: 150,
                  width: 150,
                  child: Image.asset(
                    _qrCodeImage,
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
                    'Staff has picked up trash',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Tombol Submit yang hanya aktif jika checkbox dicentang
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
                              method: widget.method,
                            ),
                          ),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFDD835),
                  foregroundColor: Colors.black,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Submit'),
              ),
            ],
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

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }
}
