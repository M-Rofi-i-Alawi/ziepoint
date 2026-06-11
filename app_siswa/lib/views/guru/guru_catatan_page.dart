import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/jenis_catatan.dart';
import '../../../utils/app_colors.dart';
import '../../../viewmodels/jenis_catatan_viewmodel.dart';

class GuruJenisCatatanPage extends StatefulWidget {
  const GuruJenisCatatanPage({super.key});
  @override
  State<GuruJenisCatatanPage> createState() => _GuruJenisCatatanPageState();
}

class _GuruJenisCatatanPageState extends State<GuruJenisCatatanPage>
    with SingleTickerProviderStateMixin {
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
    Future.microtask(() => context.read<JenisCatatanViewModel>().loadSemua());
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  Widget _buildCard(JenisCatatan item) {
    final isPelanggaran = item.tipe == 'pelanggaran';
    final color = isPelanggaran ? AppColors.merah : AppColors.hijau;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.nama,
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 15, color: color)),
                  const SizedBox(height: 4),
                  Text(item.deskripsi,
                      style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration:
                  BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
              child: Text(
                isPelanggaran ? '+${item.poin}' : '+${item.poin}',
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<JenisCatatanViewModel>();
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
                    ListView.builder(
                      itemCount: vm.pelanggaranList.length,
                      itemBuilder: (_, i) => _buildCard(vm.pelanggaranList[i]),
                    ),
                    ListView.builder(
                      itemCount: vm.prestasiList.length,
                      itemBuilder: (_, i) => _buildCard(vm.prestasiList[i]),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}