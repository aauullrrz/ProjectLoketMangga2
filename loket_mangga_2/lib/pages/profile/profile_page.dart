import 'package:flutter/material.dart';
import '../../widgets/loket_background.dart';
import '../../widgets/main_bottom_nav.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int currentIndex = 3;

  void _onNavTap(int index) {
    setState(() => currentIndex = index);
    if (index == 0) {
      Navigator.pushReplacementNamed(context, '/ticket-order');
    } else if (index == 1) {
      Navigator.pushReplacementNamed(context, '/home');
    } else if (index == 2) {
      Navigator.pushReplacementNamed(context, '/ticket-list');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: LoketBackground(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.topCenter,
              child: Image.asset('assets/images/loket_mangga2.png', height: 52),
            ),
            const SizedBox(height: 40),
            const CircleAvatar(
              radius: 46,
              backgroundColor: Colors.black,
              child: CircleAvatar(
                radius: 42,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 60, color: Colors.black),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Profil',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 26),
            TextField(
              decoration: const InputDecoration(hintText: 'Bill Gates'),
            ),
            const SizedBox(height: 14),
            TextField(
              decoration: const InputDecoration(
                hintText: 'billgates@webmail.umm.ac.id',
              ),
            ),
            const SizedBox(height: 14),
            TextField(decoration: const InputDecoration(hintText: 'No. HP')),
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
