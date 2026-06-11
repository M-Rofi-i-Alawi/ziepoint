import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../utils/app_colors.dart';
import '../../../viewmodels/catatan_viewmodel.dart';

class SiswaHistoriPage extends StatefulWidget {
  const SiswaHistoriPage({super.key});
  @override
  State<SiswaHistoriPage> createState() => _SiswaHistoriPageState();
}

class _SiswaHistoriPageState extends State<SiswaHistoriPage>
    with SingleTickerProviderStateMixin {
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CatatanViewModel>();

    return Column(
      children: [
        Container(
          color: AppColors.navy,
          child: TabBar(
            controller: _tab,
            indicatorColor: AppColors.kuning,
            labelColor: AppColors.kuning,
            unselectedLabelColor: Colors.white70,
            tabs: const [
              Tab(icon: Icon(Icons.warning_amber), text: 'Pelanggaran'),
              Tab(icon: Icon(Icons.star), text: 'Prestasi'),
            ],
          ),
        ),
        Expanded(
          child: vm.isLoading
              ? const Center(child: CircularProgressIndicator(color: AppColors.navy))
              : TabBarView(
                  controller: _tab,
                  children: [
                    // Histori Pelanggaran
                    vm.pelanggaran.isEmpty
                        ? const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.check_circle, color: AppColors.hijau, size: 60),
                                SizedBox(height: 12),
                                Text('Tidak ada pelanggaran!',
                                    style: TextStyle(color: AppColors.hijau, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.all(12),
                            itemCount: vm.pelanggaran.length,
                            itemBuilder: (_, i) {
                              final c = vm.pelanggaran[i];
                              return Card(
                                margin: const EdgeInsets.only(bottom: 10),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: AppColors.merah,
                                    child: Text('+${c.poin}',
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12)),
                                  ),
                                  title: Text(c.jenis,
                                      style: const TextStyle(fontWeight: FontWeight.bold)),
                                  subtitle: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(c.namaGuru ?? 'Guru',
                                          style: const TextStyle(color: AppColors.navy, fontSize: 12)),
                                      Text(c.tanggal,
                                          style: const TextStyle(color: Colors.grey, fontSize: 11)),
                                      if (c.keterangan != null && c.keterangan!.isNotEmpty)
                                        Text(c.keterangan!,
                                            style: const TextStyle(color: Colors.grey, fontSize: 11)),
                                    ],
                                  ),
                                  isThreeLine: true,
                                ),
                              );
                            },
                          ),

                    // Histori Prestasi
                    vm.prestasi.isEmpty
                        ? const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.emoji_events, color: Colors.grey, size: 60),
                                SizedBox(height: 12),
                                Text('Belum ada prestasi',
                                    style: TextStyle(color: Colors.grey)),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.all(12),
                            itemCount: vm.prestasi.length,
                            itemBuilder: (_, i) {
                              final c = vm.prestasi[i];
                              return Card(
                                margin: const EdgeInsets.only(bottom: 10),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: AppColors.hijau,
                                    child: Text('+${c.poin}',
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12)),
                                  ),
                                  title: Text(c.jenis,
                                      style: const TextStyle(fontWeight: FontWeight.bold)),
                                  subtitle: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(c.namaGuru ?? 'Guru',
                                          style: const TextStyle(color: AppColors.navy, fontSize: 12)),
                                      Text(c.tanggal,
                                          style: const TextStyle(color: Colors.grey, fontSize: 11)),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ],
                ),
        ),
      ],
    );
  }
}