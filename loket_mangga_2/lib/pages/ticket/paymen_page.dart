import 'package:flutter/material.dart';
import '../../widgets/loket_background.dart';
import '../../widgets/main_bottom_nav.dart';
import '../../theme/app_theme.dart';

class PaymenPage extends StatefulWidget {
  const PaymenPage({super.key});

  @override
  State<PaymenPage> createState() => _PaymenPageState();
}

class _PaymenPageState extends State<PaymenPage> {
  int currentIndex = 0;
  String? selectedMethod;

  void _onNavTap(int index) {
    setState(() => currentIndex = index);
    if (index == 1) {
      Navigator.pushReplacementNamed(context, '/home');
    } else if (index == 2) {
      Navigator.pushReplacementNamed(context, '/ticket-list');
    } else if (index == 3) {
      Navigator.pushReplacementNamed(context, '/profile');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: LoketBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            Image.asset('assets/images/loket_mangga2.png', height: 86),
            const SizedBox(height: 4),
            const Text(
              'Pilih Jenis Pembayaran',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 24),
            TextField(
              readOnly: true,
              decoration: InputDecoration(
                hintText: selectedMethod ?? 'Pilih Jenis Pembayaran',
              ),
              onTap: () {},
            ),
            const SizedBox(height: 12),
            if (selectedMethod == null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• Transfer Bank'),
                    Text('• Qris'),
                    Text('• Dana'),
                    Text('• OVO'),
                    Text('• GoPay'),
                    Text('• Pay Fast'),
                  ],
                ),
              )
            else
              Container(
                margin: const EdgeInsets.only(top: 8),
                child: Text(
                  selectedMethod!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            const SizedBox(height: 34),
            Center(
              child: SizedBox(
                width: 210,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      selectedMethod = 'Qris';
                    });
                    // kalau sudah dipilih, lanjut ke tiket list
                    Future.delayed(const Duration(milliseconds: 400), () {
                      Navigator.pushReplacementNamed(context, '/ticket-list');
                    });
                  },
                  child: const Text('Lanjut Ke Pembayaran'),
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
