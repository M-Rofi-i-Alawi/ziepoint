import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/jenis_catatan.dart';
import '../viewmodels/jenis_catatan_viewmodel.dart';

const Color kNavy = Color(0xFF1A237E);
const Color kKuning = Color(0xFFFFD700);
const Color kMerah = Color(0xFFB71C1C);
const Color kHijau = Color(0xFF2E7D32);

class JenisCatatanPage extends StatefulWidget {
  const JenisCatatanPage({super.key});

  @override
  State<JenisCatatanPage> createState() => _JenisCatatanPageState();
}

class _JenisCatatanPageState extends State<JenisCatatanPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    Future.microtask(() => context.read<JenisCatatanViewModel>().loadSemua());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildCard(JenisCatatan item) {
    final isPelanggaran = item.tipe == 'pelanggaran';
    final color = isPelanggaran ? kMerah : kHijau;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: color.withOpacity(0.3), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.nama,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.deskripsi,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                isPelanggaran ? '-${item.poin} Poin' : '+${item.poin} Poin',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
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
        // Header
        Container(
          color: kNavy,
          child: TabBar(
            controller: _tabController,
            indicatorColor: kKuning,
            labelColor: kKuning,
            unselectedLabelColor: Colors.white70,
            tabs: const [
              Tab(icon: Icon(Icons.warning_amber), text: 'Pelanggaran'),
              Tab(icon: Icon(Icons.star), text: 'Prestasi'),
            ],
          ),
        ),

        // Info card
        Container(
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: kNavy.withOpacity(0.05),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: kNavy.withOpacity(0.2)),
          ),
          child: Row(
            children: [
              Icon(Icons.info_outline, color: kNavy, size: 20),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Panduan poin penalti resmi untuk kedisiplinan siswa ZiePoint.',
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
        ),

        // Tab content
        Expanded(
          child: vm.isLoading
              ? const Center(child: CircularProgressIndicator(color: kNavy))
              : TabBarView(
                  controller: _tabController,
                  children: [
                    // Tab Pelanggaran
                    vm.pelanggaranList.isEmpty
                        ? const Center(child: Text('Belum ada data pelanggaran'))
                        : ListView.builder(
                            itemCount: vm.pelanggaranList.length,
                            itemBuilder: (_, i) => _buildCard(vm.pelanggaranList[i]),
                          ),
                    // Tab Prestasi
                    vm.prestasiList.isEmpty
                        ? const Center(child: Text('Belum ada data prestasi'))
                        : ListView.builder(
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