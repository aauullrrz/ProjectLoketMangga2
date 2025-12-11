import 'package:flutter/material.dart';
import '../../widgets/loket_background.dart';
import '../../widgets/main_bottom_nav.dart';
import '../../theme/app_theme.dart';

class TicketOrderPage extends StatefulWidget {
  const TicketOrderPage({super.key});

  @override
  State<TicketOrderPage> createState() => _TicketOrderPageState();
}

class _TicketOrderPageState extends State<TicketOrderPage> {
  int currentIndex = 0;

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

  InputDecoration _fieldDecoration(String hint, {Widget? suffixIcon}) {
    return InputDecoration(hintText: hint, suffixIcon: suffixIcon);
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Text(
      text,
      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: LoketBackground(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Image.asset('assets/images/loket_mangga2.png', height: 86),
              const SizedBox(height: 4),
              const Text(
                'Pesan Tiket Kapal Ferry Sekarang',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 22),
              // Pelabuhan Asal
              _label('Pelabuhan Asal'),
              TextField(
                decoration: _fieldDecoration(
                  'Ketapang, Banyuwangi',
                  suffixIcon: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Image.asset(
                      'assets/images/logo.png',
                      height: 24,
                      width: 24,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // Pelabuhan Tujuan
              _label('Pelabuhan Tujuan'),
              TextField(
                decoration: _fieldDecoration(
                  'Pelabuhan Tujuan',
                  suffixIcon: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Image.asset(
                      'assets/images/logo.png',
                      height: 24,
                      width: 24,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              _label('Kelas Layanan'),
              TextField(decoration: _fieldDecoration('Pilih Kelas Layanan')),
              const SizedBox(height: 14),
              _label('Jenis Pengguna Jasa'),
              TextField(decoration: _fieldDecoration('Berkendara atau Tidak?')),
              const SizedBox(height: 14),
              _label('Jadwal Masuk Pelabuhan'),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      readOnly: true,
                      decoration: _fieldDecoration(
                        'Pilih Tanggal',
                        suffixIcon: const Icon(Icons.calendar_today_outlined),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      readOnly: true,
                      decoration: _fieldDecoration(
                        'Pilih Jam',
                        suffixIcon: const Icon(Icons.access_time),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _label('Penumpang'),
              TextField(
                readOnly: true,
                decoration: _fieldDecoration('Pilih Penumpang'),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: 140,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/ticket-passenger');
                  },
                  child: const Text('Cari Tiket'),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
      bottomNavigationBar: MainBottomNav(
        currentIndex: currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
