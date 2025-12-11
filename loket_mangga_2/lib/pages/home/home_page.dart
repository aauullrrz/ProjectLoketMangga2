import 'package:flutter/material.dart';
import '../../widgets/loket_background.dart';
import '../../widgets/main_bottom_nav.dart';
import '../../theme/app_theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 1;

  void _onNavTap(int index) {
    setState(() => currentIndex = index);
    if (index == 0) {
      Navigator.pushNamed(context, '/ticket-order');
    } else if (index == 2) {
      Navigator.pushNamed(context, '/ticket-list');
    } else if (index == 3) {
      Navigator.pushNamed(context, '/profile');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: LoketBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 28),
            Image.asset('assets/images/loket_mangga2.png', height: 86),
            const SizedBox(height: 4),
            const Text(
              'Pemesanan tiket kapal fery',
              style: TextStyle(
                fontSize: 13,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 40),
            // Tombol "Pesan Tiket"
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/ticket-order');
              },
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'Pesan Tiket',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Icon(Icons.search, color: Colors.white),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // tombol "Lihat Daftar Tiket"
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/ticket-list');
              },
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'Lihat Daftar Tiket',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Icon(Icons.menu, color: Colors.black),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MainBottomNav(
        currentIndex: currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
