import 'package:flutter/material.dart';
import '../models/jenis_catatan.dart';
import '../services/api_service.dart';

class JenisCatatanViewModel extends ChangeNotifier {
  List<JenisCatatan> pelanggaranList = [];
  List<JenisCatatan> prestasiList = [];
  List<JenisCatatan> allList = [];
  bool isLoading = false;

  Future<void> loadSemua() async {
    isLoading = true;
    notifyListeners();
    try {
      pelanggaranList = await ApiService.getJenisCatatan('pelanggaran');
      prestasiList = await ApiService.getJenisCatatan('prestasi');
      allList = [...pelanggaranList, ...prestasiList];
    } catch (e) {
      debugPrint('Error: $e');
    }
    isLoading = false;
    notifyListeners();
  }
}