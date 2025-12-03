import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:trash2cash/widgets/bottom_nav_bar.dart';  // Import BottomNavBar
import 'form_data_sampah.dart'; // Import DataFormPage
import 'home_screen.dart';
import 'reedem_points_page.dart';
import 'transaction_history_page.dart';

// Halaman Setor Sampah
class SetorSampahScreen extends StatefulWidget {
  const SetorSampahScreen({super.key});

  @override
  _SetorSampahScreenState createState() => _SetorSampahScreenState();
}

class _SetorSampahScreenState extends State<SetorSampahScreen> {
  List<XFile>? _images = []; // Daftar gambar yang dipilih, maksimal 2 gambar

  // Fungsi untuk memilih gambar dari galeri
  Future<void> _pickImages() async {
    final ImagePicker picker = ImagePicker();
    // Memilih maksimal 2 gambar
    final List<XFile>? selectedImages = await picker.pickMultiImage();

    if (selectedImages != null && selectedImages.length + (_images?.length ?? 0) <= 2) {
      setState(() {
        _images?.addAll(selectedImages);
      });
    } else {
      // Jika lebih dari 2 gambar, tampilkan pesan
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Maksimal 2 gambar diperbolehkan')),
      );
    }
  }

  // Navigasi ke halaman form pengisian data sampah
  void _submit() {
    if (_images != null && _images!.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DataFormPage(images: _images!)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harap unggah gambar terlebih dahulu')),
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
          'Setor Sampah',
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
              'Upload Your Trash',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: _images == null || _images!.isEmpty
                  ? const Text(
                      'No images selected.',
                      style: TextStyle(fontSize: 16),
                    )
                  : Column(
                      children: _images!.map((image) {
                        return Image.file(
                          File(image.path),
                          height: 200,
                          width: 200,
                          fit: BoxFit.cover,
                        );
                      }).toList(),
                    ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _pickImages,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFC107),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
              child: const Text('Upload Your Trash', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFC107),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
              child: const Text('Submit', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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
