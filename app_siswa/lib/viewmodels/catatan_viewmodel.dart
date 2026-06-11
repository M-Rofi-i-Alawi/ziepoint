import 'package:flutter/material.dart';
import '../models/catatan_siswa.dart';
import '../services/api_service.dart';

class CatatanViewModel extends ChangeNotifier {
  List<CatatanSiswa> catatanList = [];
  Map<String, dynamic> poin = {
    'total_pelanggaran': 0,
    'total_prestasi': 0,
    'jumlah_pelanggaran': 0,
    'jumlah_prestasi': 0,
  };
  bool isLoading = false;

  Future<void> loadCatatanSiswa(int idSiswa) async {
    isLoading = true;
    notifyListeners();
    try {
      catatanList = await ApiService.getCatatanSiswa(idSiswa);
      poin = await ApiService.getPoinSiswa(idSiswa);
    } catch (e) {
      debugPrint('Error: $e');
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> loadAllCatatan() async {
    isLoading = true;
    notifyListeners();
    try {
      catatanList = await ApiService.getAllCatatan();
    } catch (e) {
      debugPrint('Error: $e');
    }
    isLoading = false;
    notifyListeners();
  }

  Future<bool> addCatatan(Map<String, dynamic> data) async {
    try {
      final success = await ApiService.addCatatan(data);
      if (success) await loadAllCatatan();
      return success;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteCatatan(int id, {int? idSiswa}) async {
    try {
      final success = await ApiService.deleteCatatan(id);
      if (success) {
        if (idSiswa != null) {
          await loadCatatanSiswa(idSiswa);
        } else {
          await loadAllCatatan();
        }
      }
      return success;
    } catch (e) {
      return false;
    }
  }

  List<CatatanSiswa> get pelanggaran =>
      catatanList.where((c) => c.tipe == 'pelanggaran').toList();
  List<CatatanSiswa> get prestasi =>
      catatanList.where((c) => c.tipe == 'prestasi').toList();
}