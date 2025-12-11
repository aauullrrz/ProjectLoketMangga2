import 'package:flutter/material.dart';
import '../../widgets/loket_background.dart';
import '../../widgets/main_bottom_nav.dart';
import '../../theme/app_theme.dart';

class PassengerFromPage extends StatefulWidget {
  const PassengerFromPage({super.key});

  @override
  State<PassengerFromPage> createState() => _PassengerFromPageState();
}

class _PassengerFromPageState extends State<PassengerFromPage> {
  int currentIndex = 0;
  bool showForm = false;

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
            Text(
              showForm
                  ? 'Isi Identitas Penumpang'
                  : 'Pilih Tiket Yang Tersedia',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: showForm ? _buildForm() : _buildTicketList(),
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

  Widget _buildTicketCard(String route, String dermaga) {
    return GestureDetector(
      onTap: () {
        setState(() => showForm = true);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    route,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  const Text('Reguler', style: TextStyle(fontSize: 12)),
                  const Text('Kapal xxxxxxxx', style: TextStyle(fontSize: 12)),
                  Text(
                    'Dermaga $dermaga',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            Image.asset('assets/images/logo.png', height: 40),
            const SizedBox(width: 8),
            const Text(
              'Rp.16.500',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketList() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildTicketCard('Ketapang - Gilimanuk', 'I'),
          _buildTicketCard('Ketapang - Gilimanuk', 'II'),
          _buildTicketCard('Ketapang - Gilimanuk', 'III'),
        ],
      ),
    );
  }

  Widget _buildForm() {
    return SingleChildScrollView(
      child: Column(
        children: [
          TextField(
            decoration: const InputDecoration(hintText: 'Nama Lengkap'),
          ),
          const SizedBox(height: 12),
          TextField(
            decoration: const InputDecoration(hintText: 'Alamat Email'),
          ),
          const SizedBox(height: 12),
          TextField(
            decoration: const InputDecoration(
              hintText: 'Tempat, Tanggal Lahir',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            decoration: const InputDecoration(hintText: 'Jenis Identitas'),
          ),
          const SizedBox(height: 12),
          TextField(
            decoration: const InputDecoration(hintText: 'No Identitas'),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: 160,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/payment');
              },
              child: const Text('Pesan Tiket'),
            ),
          ),
          const SizedBox(height: 18),
        ],
      ),
    );
  }
}
