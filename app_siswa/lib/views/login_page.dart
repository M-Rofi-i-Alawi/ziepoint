import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../utils/app_colors.dart';
import 'guru/guru_home_page.dart';
import 'siswa/siswa_home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final emailCtrl = TextEditingController();
  final nisCtrl = TextEditingController();
  final passwordGuruCtrl = TextEditingController();
  final passwordSiswaCtrl = TextEditingController();
  bool _obscureGuru = true;
  bool _obscureSiswa = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loginGuru() async {
    final vm = context.read<AuthViewModel>();
    final role = await vm.loginGuru(emailCtrl.text.trim(), passwordGuruCtrl.text.trim());
    if (role != null) {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => const GuruHomePage()));
    } else {
      _showError(vm.errorMessage ?? 'Login gagal!');
    }
  }

  Future<void> _loginSiswa() async {
    final vm = context.read<AuthViewModel>();
    final role = await vm.loginSiswa(nisCtrl.text.trim(), passwordSiswaCtrl.text.trim());
    if (role != null) {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => const SiswaHomePage()));
    } else {
      _showError(vm.errorMessage ?? 'Login gagal!');
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.red),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscure = false,
    bool isPassword = false,
    VoidCallback? onToggle,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.navy),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.navy, width: 2),
        ),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(obscure ? Icons.visibility : Icons.visibility_off,
                    color: AppColors.navy),
                onPressed: onToggle,
              )
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AuthViewModel>();
    return Scaffold(
      backgroundColor: AppColors.navy,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            elevation: 10,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  decoration: const BoxDecoration(
                    color: AppColors.navy,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.navy,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.kuning, width: 3),
                        ),
                        child: const Icon(Icons.school, size: 44, color: AppColors.kuning),
                      ),
                      const SizedBox(height: 10),
                      const Text('SMKN 1 Cianjur',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.kuning)),
                      const Text('Sistem ZiePoint',
                          style: TextStyle(color: Colors.white70, fontSize: 13)),
                    ],
                  ),
                ),

                // Tab bar
                Container(
                  color: AppColors.navy,
                  child: TabBar(
                    controller: _tabController,
                    indicatorColor: AppColors.kuning,
                    labelColor: AppColors.kuning,
                    unselectedLabelColor: Colors.white60,
                    tabs: const [
                      Tab(icon: Icon(Icons.person_outline), text: 'Guru'),
                      Tab(icon: Icon(Icons.school_outlined), text: 'Siswa'),
                    ],
                  ),
                ),

                // Form
                SizedBox(
                  height: 280,
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      // Form Guru
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            _buildTextField(
                              controller: emailCtrl,
                              label: 'Email',
                              icon: Icons.email,
                            ),
                            const SizedBox(height: 16),
                            _buildTextField(
                              controller: passwordGuruCtrl,
                              label: 'Password',
                              icon: Icons.lock,
                              obscure: _obscureGuru,
                              isPassword: true,
                              onToggle: () => setState(() => _obscureGuru = !_obscureGuru),
                            ),
                            const SizedBox(height: 20),
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.navy,
                                  foregroundColor: AppColors.kuning,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                ),
                                onPressed: vm.isLoading ? null : _loginGuru,
                                child: vm.isLoading
                                    ? const CircularProgressIndicator(color: AppColors.kuning)
                                    : const Text('MASUK SEBAGAI GURU',
                                        style: TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Form Siswa
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            _buildTextField(
                              controller: nisCtrl,
                              label: 'NIS',
                              icon: Icons.badge,
                            ),
                            const SizedBox(height: 16),
                            _buildTextField(
                              controller: passwordSiswaCtrl,
                              label: 'Password',
                              icon: Icons.lock,
                              obscure: _obscureSiswa,
                              isPassword: true,
                              onToggle: () => setState(() => _obscureSiswa = !_obscureSiswa),
                            ),
                            const SizedBox(height: 20),
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.hijau,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                ),
                                onPressed: vm.isLoading ? null : _loginSiswa,
                                child: vm.isLoading
                                    ? const CircularProgressIndicator(color: Colors.white)
                                    : const Text('MASUK SEBAGAI SISWA',
                                        style: TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}