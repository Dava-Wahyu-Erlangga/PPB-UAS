import 'package:flutter/material.dart';
import '../widgets/article_card.dart';
import '../widgets/feature_button.dart';
import '../widgets/bottom_nav_bar.dart';
import '../services/coins_service.dart';
import 'waste_detail_screen.dart'; 
import 'waste_detail_screen2.dart'; 
import 'setor_sampah.dart';  // Import SetorSampahScreen
import 'guide_information_page.dart';  // Import GuideInformationPage
import 'reedem_points_page.dart';  // Import RedeemPointsPage
import 'transaction_history_page.dart';  // Import TransactionHistoryPage

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int totalCoins = 0;

  @override
  void initState() {
    super.initState();
    _loadCoins();
  }

  void _loadCoins() {
    // Baca dari shared preferences atau state management
    // Untuk sekarang, nilai diambil dari variable global atau service
    setState(() {
      totalCoins = CoinsService.getTotalCoins();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Refresh coins setiap kali kembali ke halaman ini
    _loadCoins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with name and coins
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'HI',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'Johanes',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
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
                            '$totalCoins',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Articles section
                const Text(
                  'More Article...',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // Article cards
                Row(
                  children: [
                    Expanded(
                      child: ArticleCard(
                        imageUrl: 'images/sampah1.png',
                        title: 'Sampah',
                        subtitle: 'Kini Kian Merajalela!',
                        onTap: () {
                          // Navigate ke WasteDetailScreen saat artikel di-tap
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const WasteDetailScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ArticleCard(
                        imageUrl: 'images/sampah2.png',
                        title: 'Inovasi',
                        subtitle: 'Bank Sampah Di Masyarakat',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const WasteDetailScreen2(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Main features
                const Text(
                  'Main Fitur',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // Feature buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    FeatureButton(
                      icon: Icons.delete_outline,
                      backgroundColor: const Color(0xFFFFF2CC),
                      onTap: () {
                        // Navigate ke SetorSampahScreen saat delete_outline di-tap
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SetorSampahScreen(),
                          ),
                        );
                      },
                    ),
                    FeatureButton(
                      icon: Icons.attach_money,
                      backgroundColor: const Color(0xFFFFF2CC),
                      onTap: () {
                        // Navigate ke RedeemPointsPage saat attach_money di-tap
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RedeemPointsPage(),
                          ),
                        );
                      },
                    ),
                    FeatureButton(
                      icon: Icons.history,
                      backgroundColor: const Color(0xFFFFF2CC),
                      onTap: () {
                        // Navigate ke TransactionHistoryPage
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const TransactionHistoryPage(),
                          ),
                        );
                      },
                    ),
                    FeatureButton(
                      icon: Icons.help_outline,
                      backgroundColor: const Color(0xFFFFF2CC),
                      onTap: () {
                        // Navigate ke GuideInformationPage saat help_outline di-tap
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const GuideInformationPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Trash to Cash section
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Trash',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'To',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'Cash',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Make Money From Trash',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Image.asset(
                        'images/iconsampahduit.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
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
      ),
    );
  }
}
