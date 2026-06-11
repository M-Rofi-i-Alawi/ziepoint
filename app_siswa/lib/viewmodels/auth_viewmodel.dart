import 'package:flutter/material.dart';
import '../../services/api_service.dart';
import '../../models/user_model.dart';

class AuthViewModel extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  UserModel? currentUser;

  Future<String?> loginGuru(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      final result = await ApiService.loginGuru(email, password);
      if (result['success']) {
        currentUser = ApiService.currentUser;
        isLoading = false;
        notifyListeners();
        return 'guru';
      }
      errorMessage = result['message'];
    } catch (e) {
      errorMessage = 'Gagal konek ke server!';
    }
    isLoading = false;
    notifyListeners();
    return null;
  }

  Future<String?> loginSiswa(String nis, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      final result = await ApiService.loginSiswa(nis, password);
      if (result['success']) {
        currentUser = ApiService.currentUser;
        isLoading = false;
        notifyListeners();
        return 'siswa';
      }
      errorMessage = result['message'];
    } catch (e) {
      errorMessage = 'Gagal konek ke server!';
    }
    isLoading = false;
    notifyListeners();
    return null;
  }

  void logout() {
    ApiService.logout();
    currentUser = null;
    notifyListeners();
  }
}