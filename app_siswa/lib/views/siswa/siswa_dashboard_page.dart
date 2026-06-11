import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../utils/app_colors.dart';
import '../../../viewmodels/auth_viewmodel.dart';
import '../../../viewmodels/catatan_viewmodel.dart';

class SiswaDashboardPage extends StatelessWidget {
  const SiswaDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final siswa = context.watch<AuthViewModel>().currentUser;
    final vm = context.watch<CatatanViewModel>();

    final totalPelanggaran = vm.poin['total_pelanggaran'] ?? 0;
    final totalPrestasi = vm.poin['total_prestasi'] ?? 0;
    final jumlahPelanggaran = vm.poin['jumlah_pelanggaran'] ?? 0;
    final jumlahPrestasi = vm.poin['jumlah_prestasi'] ?? 0;

    String statusText;
    Color statusColor;
    if (jumlahPelanggaran == 0) {
      statusText = 'Belum ada pelanggaran. Pertahankan sikap baikmu!';
      statusColor = AppColors.hijau;
    } else if (totalPelanggaran <= 10) {
      statusText = 'Kamu punya beberapa pelanggaran. Tingkatkan kedisiplinanmu!';
      statusColor = Colors.orange;
    } else {
      statusText = 'Perhatian! Kamu banyak melanggar aturan sekolah.';
      statusColor = AppColors.merah;
    }

    return vm.isLoading
        ? const Center(child: CircularProgressIndicator(color: AppColors.navy))
        : SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Kartu Poin
                Row(
                  children: [
                    // Card Prestasi
                    Expanded(
                      child: Container(
                        height: 130,
                        decoration: BoxDecoration(
                          color: AppColors.hijau,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.emoji_events, color: Colors.white, size: 28),
                            const Spacer(),
                            Text('$totalPrestasi',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold)),
                            const Text('Poin Prestasi',
                                style: TextStyle(color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Card Pelanggaran
                    Expanded(
                      child: Container(
                        height: 130,
                        decoration: BoxDecoration(
                          color: AppColors.merah,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.warning_amber, color: Colors.white, size: 28),
                            const Spacer(),
                            Text('$totalPelanggaran',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold)),
                            const Text('Poin Pelanggaran',
                                style: TextStyle(color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Status Disiplin
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: statusColor.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.shield, color: statusColor, size: 18),
                          const SizedBox(width: 6),
                          Text('Status Disiplin',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, color: statusColor)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(statusText, style: TextStyle(color: statusColor, fontSize: 13)),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          _statChip(Icons.warning, '$jumlahPelanggaran Pelanggaran', AppColors.merah),
                          const SizedBox(width: 8),
                          _statChip(Icons.star, '$jumlahPrestasi Prestasi', AppColors.hijau),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Catatan Terbaru
                const Text('Catatan Terbaru',
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.navy)),
                const SizedBox(height: 10),
                if (vm.catatanList.isEmpty)
                  const Center(child: Text('Belum ada catatan', style: TextStyle(color: Colors.grey)))
                else
                  ...vm.catatanList.take(5).map((c) {
                    final isPelanggaran = c.tipe == 'pelanggaran';
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              isPelanggaran ? AppColors.merah : AppColors.hijau,
                          radius: 20,
                          child: Text(
                            isPelanggaran ? '+${c.poin}' : '+${c.poin}',
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 11),
                          ),
                        ),
                        title: Text(c.jenis,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14)),
                        subtitle: Text(
                            '${c.tanggal}  •  ${c.namaGuru ?? "Guru"}',
                            style: const TextStyle(fontSize: 11, color: Colors.grey)),
                      ),
                    );
                  }),
              ],
            ),
          );
  }

  Widget _statChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}