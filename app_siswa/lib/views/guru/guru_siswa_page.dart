import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/siswa.dart';
import '../../../utils/app_colors.dart';
import '../../../viewmodels/siswa_viewmodel.dart';

class GuruSiswaPage extends StatefulWidget {
  const GuruSiswaPage({super.key});
  @override
  State<GuruSiswaPage> createState() => _GuruSiswaPageState();
}

class _GuruSiswaPageState extends State<GuruSiswaPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<SiswaViewModel>().loadSiswa());
  }

  void _showForm({Siswa? siswa}) {
    final namaCtrl = TextEditingController(text: siswa?.nama);
    final kelasCtrl = TextEditingController(text: siswa?.kelas);
    final nisCtrl = TextEditingController(text: siswa?.nis);
    final emailCtrl = TextEditingController(text: siswa?.email);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(siswa == null ? 'Tambah Siswa' : 'Edit Siswa',
            style: const TextStyle(color: AppColors.navy, fontWeight: FontWeight.bold)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: namaCtrl,
                  decoration: const InputDecoration(labelText: 'Nama', prefixIcon: Icon(Icons.person, color: AppColors.navy))),
              const SizedBox(height: 8),
              TextField(controller: kelasCtrl,
                  decoration: const InputDecoration(labelText: 'Kelas', prefixIcon: Icon(Icons.class_, color: AppColors.navy))),
              const SizedBox(height: 8),
              TextField(controller: nisCtrl,
                  decoration: const InputDecoration(labelText: 'NIS', prefixIcon: Icon(Icons.badge, color: AppColors.navy))),
              const SizedBox(height: 8),
              TextField(controller: emailCtrl,
                  decoration: const InputDecoration(labelText: 'Email (opsional)', prefixIcon: Icon(Icons.email, color: AppColors.navy))),
              if (siswa == null) ...[
                const SizedBox(height: 8),
                const Text('Password default: siswa123', style: TextStyle(color: Colors.grey, fontSize: 12)),
              ]
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context),
              child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.navy, foregroundColor: AppColors.kuning),
            onPressed: () async {
              final vm = context.read<SiswaViewModel>();
              final data = Siswa(
                nama: namaCtrl.text.trim(),
                kelas: kelasCtrl.text.trim(),
                nis: nisCtrl.text.trim(),
                email: emailCtrl.text.trim().isEmpty ? null : emailCtrl.text.trim(),
              );
              bool success = siswa == null
                  ? await vm.addSiswa(data)
                  : await vm.updateSiswa(siswa.id!, data);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(success ? 'Berhasil!' : 'Gagal!'),
                backgroundColor: success ? AppColors.hijau : Colors.red,
              ));
            },
            child: Text(siswa == null ? 'Simpan' : 'Update'),
          ),
        ],
      ),
    );
  }

  Future<void> _delete(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Siswa'),
        content: const Text('Yakin ingin menghapus?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await context.read<SiswaViewModel>().deleteSiswa(id);
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Data dihapus!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SiswaViewModel>();
    return Scaffold(
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator(color: AppColors.navy))
          : vm.siswaList.isEmpty
              ? const Center(child: Text('Belum ada data siswa'))
              : RefreshIndicator(
                  onRefresh: () => context.read<SiswaViewModel>().loadSiswa(),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: vm.siswaList.length,
                    itemBuilder: (_, i) {
                      final s = vm.siswaList[i];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(color: AppColors.kuning, width: 1.5),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: AppColors.navy,
                            child: Text('${s.id}',
                                style: const TextStyle(color: AppColors.kuning, fontWeight: FontWeight.bold)),
                          ),
                          title: Text(s.nama,
                              style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.navy)),
                          subtitle: Text('${s.kelas}  •  NIS: ${s.nis}',
                              style: const TextStyle(color: AppColors.hijau)),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(icon: const Icon(Icons.edit, color: AppColors.hijau),
                                  onPressed: () => _showForm(siswa: s)),
                              IconButton(icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () => _delete(s.id!)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.kuning,
        onPressed: () => _showForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}