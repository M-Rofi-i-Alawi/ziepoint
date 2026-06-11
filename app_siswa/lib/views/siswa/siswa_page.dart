import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/siswa.dart';
import '../../viewmodels/siswa_viewmodel.dart';

const Color kNavy = Color(0xFF1A237E);
const Color kKuning = Color(0xFFFFD700);
const Color kHijau = Color(0xFF2E7D32);

class SiswaPage extends StatefulWidget {
  const SiswaPage({super.key});

  @override
  State<SiswaPage> createState() => _SiswaPageState();
}

class _SiswaPageState extends State<SiswaPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<SiswaViewModel>().loadSiswa());
  }

  void _showForm({Siswa? siswa}) {
    final namaCtrl = TextEditingController(text: siswa?.nama);
    final kelasCtrl = TextEditingController(text: siswa?.kelas);
    final nisCtrl = TextEditingController(text: siswa?.nis);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          siswa == null ? 'Tambah Siswa' : 'Edit Siswa',
          style: const TextStyle(color: kNavy, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: namaCtrl,
                decoration: const InputDecoration(labelText: 'Nama', prefixIcon: Icon(Icons.person, color: kNavy))),
            TextField(controller: kelasCtrl,
                decoration: const InputDecoration(labelText: 'Kelas', prefixIcon: Icon(Icons.class_, color: kNavy))),
            TextField(controller: nisCtrl,
                decoration: const InputDecoration(labelText: 'NIS', prefixIcon: Icon(Icons.badge, color: kNavy))),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context),
              child: const Text('Batal', style: TextStyle(color: Colors.grey))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: kNavy, foregroundColor: kKuning),
            onPressed: () async {
              final vm = context.read<SiswaViewModel>();
              final data = Siswa(
                nama: namaCtrl.text.trim(),
                kelas: kelasCtrl.text.trim(),
                nis: nisCtrl.text.trim(),
              );
              bool success = siswa == null
                  ? await vm.addSiswa(data)
                  : await vm.updateSiswa(siswa.id!, data);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(success ? 'Berhasil!' : 'Gagal!'),
                backgroundColor: success ? kHijau : Colors.red,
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
      final success = await context.read<SiswaViewModel>().deleteSiswa(id);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(success ? 'Dihapus!' : 'Gagal!'),
        backgroundColor: success ? kHijau : Colors.red,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SiswaViewModel>();
    return Scaffold(
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator(color: kNavy))
          : vm.siswaList.isEmpty
              ? const Center(child: Text('Belum ada data siswa'))
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: vm.siswaList.length,
                  itemBuilder: (_, i) {
                    final s = vm.siswaList[i];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: const BorderSide(color: kKuning, width: 1.5),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: kNavy,
                          child: Text('${s.id}',
                              style: const TextStyle(color: kKuning, fontWeight: FontWeight.bold)),
                        ),
                        title: Text(s.nama,
                            style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy)),
                        subtitle: Text('Kelas: ${s.kelas}  •  NIS: ${s.nis}',
                            style: const TextStyle(color: kHijau)),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(icon: const Icon(Icons.edit, color: kHijau),
                                onPressed: () => _showForm(siswa: s)),
                            IconButton(icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _delete(s.id!)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: kNavy,
        foregroundColor: kKuning,
        onPressed: () => _showForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}