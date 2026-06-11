import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../utils/app_colors.dart';
import '../../../viewmodels/auth_viewmodel.dart';
import '../../../viewmodels/catatan_viewmodel.dart';
import '../../../viewmodels/jenis_catatan_viewmodel.dart';
import '../login_page.dart';
import 'siswa_dashboard_page.dart';
import 'siswa_histori_page.dart';
import 'siswa_jenis_catatan_page.dart';

class SiswaHomePage extends StatefulWidget {
  const SiswaHomePage({super.key});
  @override
  State<SiswaHomePage> createState() => _SiswaHomePageState();
}

class _SiswaHomePageState extends State<SiswaHomePage> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    final siswa = context.read<AuthViewModel>().currentUser;
    if (siswa != null) {
      Future.microtask(() {
        context.read<CatatanViewModel>().loadCatatanSiswa(siswa.id);
        context.read<JenisCatatanViewModel>().loadSemua();
      });
    }
  }

  void _logout() {
    context.read<AuthViewModel>().logout();
    Navigator.pushReplacement(context,
        MaterialPageRoute(builder: (_) => const LoginPage()));
  }

  @override
  Widget build(BuildContext context) {
    final siswa = context.watch<AuthViewModel>().currentUser;

    final pages = [
      const SiswaDashboardPage(),
      const SiswaHistoriPage(),
      const SiswaJenisCatatanPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.kuning,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(siswa?.nama ?? 'Siswa',
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            Text('${siswa?.nis ?? ''}  |  ${siswa?.kelas ?? ''}',
                style: const TextStyle(fontSize: 11, color: Colors.white70)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: _logout),
        ],
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        selectedItemColor: AppColors.navy,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Histori'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Jenis Catatan'),
        ],
      ),
    );
  }
}