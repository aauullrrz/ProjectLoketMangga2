import 'package:flutter/material.dart';
import '../../widgets/loket_background.dart';
import '../../theme/app_theme.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LoketBackground(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 28),
              Image.asset('assets/images/loket_mangga2.png', height: 90),
              const SizedBox(height: 8),
              const Text(
                'Daftar Akun',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 26),
              TextField(
                decoration: const InputDecoration(
                  hintText: 'Billgates Ganteng',
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                decoration: const InputDecoration(
                  hintText: 'billgates@webmail.umm.ac.id',
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                obscureText: true,
                decoration: const InputDecoration(hintText: 'Password'),
              ),
              const SizedBox(height: 14),
              TextField(
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: 'Konfirmasi Password',
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/home');
                  },
                  child: const Text('Daftar'),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: const [
                  Expanded(child: Divider(thickness: 1, color: Colors.blue)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      'Atau',
                      style: TextStyle(fontSize: 12, color: Colors.blue),
                    ),
                  ),
                  Expanded(child: Divider(thickness: 1, color: Colors.blue)),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.black12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  children: const [
                    Icon(Icons.person_outline),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Lanjutkan dengan akun google',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
