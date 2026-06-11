import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/app_colors.dart';
import '../../viewmodels/auth_viewmodel.dart';
import '../login_page.dart';
import 'guru_siswa_page.dart';
import 'guru_catatan_page.dart';
// ignore: unused_import
import 'guru_jenis_catatan_page.dart';

class GuruHomePage extends StatefulWidget {
  const GuruHomePage({super.key});
  @override
  State<GuruHomePage> createState() => _GuruHomePageState();
}

class _GuruHomePageState extends State<GuruHomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    GuruSiswaPage(),
    GuruCatatanPage(),
    GuruJenisCatatanPage(),
  ];

  void _logout() {
    context.read<AuthViewModel>().logout();
    Navigator.pushReplacement(context,
        MaterialPageRoute(builder: (_) => const LoginPage()));
  }

  @override
  Widget build(BuildContext context) {
    final guru = context.watch<AuthViewModel>().currentUser;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.kuning,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('SMKN 1 Cianjur',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            Text(guru?.nama ?? 'Guru',
                style: const TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: _logout),
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        selectedItemColor: AppColors.navy,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Data Siswa'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'Catatan'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Jenis Catatan'),
        ],
      ),
    );
  }
}

class GuruCatatanPage extends StatelessWidget {
  const GuruCatatanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Catatan Page'),
      ),
    );
  }
}