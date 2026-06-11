import 'package:flutter/material.dart';
import '../models/siswa.dart';
import '../services/api_service.dart';

class SiswaViewModel extends ChangeNotifier {
  List<Siswa> siswaList = [];
  bool isLoading = false;

  Future<void> loadSiswa() async {
    isLoading = true;
    notifyListeners();
    try {
      siswaList = await ApiService.getSiswa();
    } catch (e) {
      debugPrint('Error: $e');
    }
    isLoading = false;
    notifyListeners();
  }

  Future<bool> addSiswa(Siswa siswa) async {
    try {
      await ApiService.addSiswa(siswa);
      await loadSiswa();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateSiswa(int id, Siswa siswa) async {
    try {
      await ApiService.updateSiswa(id, siswa);
      await loadSiswa();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteSiswa(int id) async {
    try {
      await ApiService.deleteSiswa(id);
      await loadSiswa();
      return true;
    } catch (e) {
      return false;
    }
  }
}