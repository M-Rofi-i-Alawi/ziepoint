import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';
import 'siswa/siswa_page.dart';
import 'jenis_catatan_page.dart';
import 'login_page.dart';

const Color kNavy = Color(0xFF1A237E);
const Color kKuning = Color(0xFFFFD700);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    SiswaPage(),
    JenisCatatanPage(),
  ];

  void _logout() {
    context.read<AuthViewModel>().logout();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kNavy,
        foregroundColor: kKuning,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SMKN 1 Cianjur',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text('Sistem ZiePoint',
                style: TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        selectedItemColor: kNavy,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Data Siswa',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'Jenis Catatan',
          ),
        ],
      ),
    );
  }
}