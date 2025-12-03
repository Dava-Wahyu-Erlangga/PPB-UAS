import 'package:trash2cash/widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'setor_sampah.dart';
import 'reedem_points_page.dart';
import 'transaction_history_page.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'direct_delivery_page.dart';
import 'pickup_by_staff_page.dart';
import '../models/trash_points.dart';

class DataFormPage extends StatefulWidget {
  final List<XFile> images;
  const DataFormPage({super.key, required this.images});

  @override
  _DataFormPageState createState() => _DataFormPageState();
}

class _DataFormPageState extends State<DataFormPage> {
  final TextEditingController _jenisSampahController = TextEditingController();
  final TextEditingController _beratController = TextEditingController();
  String? _selectedTrashKey;
  String? _selectedMethod;
  double totalWeight = 0;

  @override
  void dispose() {
    _jenisSampahController.dispose();
    _beratController.dispose();
    super.dispose();
  }

  // Fungsi untuk menghitung total berat
  void _calculateTotalWeight() {
    setState(() {
      totalWeight = 0;
      final text = _beratController.text.replaceAll(RegExp(r'[^0-9.]'), '');
      if (text.isNotEmpty) {
        try {
          totalWeight = double.parse(text);
        } catch (e) {
          totalWeight = 0;
        }
      }
    });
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
          'Setor Sampah',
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
            // Image previews
            if (widget.images.isNotEmpty) ...[
              SizedBox(
                height: 110,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final img = widget.images[index];
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        File(img.path),
                        width: 110,
                        height: 110,
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemCount: widget.images.length,
                ),
              ),
              const SizedBox(height: 24),
            ],

            const Text(
              'Input Trash Information',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),

            // Dropdown for jenis sampah (choose from guide)
            DropdownButtonFormField<String>(
              value: _selectedTrashKey,
              items: TrashPoints.getAvailableTypes().map((entry) {
                return DropdownMenuItem<String>(
                  value: entry.key,
                  child: Text(entry.value),
                );
              }).toList(),
              onChanged: (val) {
                setState(() {
                  _selectedTrashKey = val;
                });
              },
              decoration: const InputDecoration(
                hintText: 'Pilih jenis sampah',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _beratController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'Enter trash weight (kg)',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              ),
              onChanged: (value) => _calculateTotalWeight(),
            ),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$totalWeight Kg', // Total berat dinamis
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 4),
                    // Show calculated points if type selected
                    Text(
                      _selectedTrashKey != null
                          ? '${TrashPoints.calculatePoints(_selectedTrashKey!, totalWeight)} Points'
                          : 'Pilih jenis sampah untuk lihat poin',
                      style: const TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            const Text(
              'Choose Method',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Direct Delivery
                _buildChoiceButton(
                  'Direct Delivery',
                  'images/Frame 1.png',
                  'Direct Delivery',
                ),
                // Pick Up By Staff
                _buildChoiceButton(
                  'Pick Up By Staff',
                  'images/Frame 2.png',
                  'Pick Up By Staff',
                ),
              ],
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                // Ambil data dari selected dropdown dan metode pengantaran
                String jenisSampah = _selectedTrashKey != null ? TrashPoints.displayNames[_selectedTrashKey!] ?? _selectedTrashKey! : '';
                String berat = _beratController.text.trim();

                if (_selectedTrashKey != null && berat.isNotEmpty && _selectedMethod != null) {
                  // Navigasi ke halaman yang sesuai berdasarkan metode
                  if (_selectedMethod == 'Direct Delivery') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DirectDeliveryPage(
                          jenisSampah: jenisSampah,
                          berat: berat,
                          method: _selectedMethod ?? 'Unknown',
                        ),
                      ),
                    );
                  } else if (_selectedMethod == 'Pick Up By Staff') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PickupByStaffPage(
                          jenisSampah: jenisSampah,
                          berat: berat,
                          method: _selectedMethod ?? 'Unknown',
                        ),
                      ),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Harap isi semua kolom dan pilih metode')),
                  );
                }
              },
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
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: 1,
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

  Widget _buildChoiceButton(String title, String imagePath, String method) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMethod = method;
        });
      },
      child: Container(
        width: 150,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: _selectedMethod == method ? const Color(0xFFFFEB3B) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _selectedMethod == method ? Colors.transparent : const Color(0xFFFFEB3B),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              height: 60,
              width: 60,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _selectedMethod == method ? Colors.black : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
