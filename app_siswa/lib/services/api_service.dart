import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/siswa.dart';
import '../models/jenis_catatan.dart';
import '../models/catatan_siswa.dart';
import '../models/user_model.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:3000';
  static String? token;
  static UserModel? currentUser;

  static Map<String, String> get headers => {
        'Content-Type': 'application/json',
        'authorization': token ?? '',
      };

  static Future<Map<String, dynamic>> loginGuru(String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/login/guru'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    final data = jsonDecode(res.body);
    if (res.statusCode == 200) {
      token = data['token'];
      currentUser = UserModel.fromJson(data['data'], 'guru');
      return {'success': true, 'role': 'guru'};
    }
    return {'success': false, 'message': data['message']};
  }

  static Future<Map<String, dynamic>> loginSiswa(String nis, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/login/siswa'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'nis': nis, 'password': password}),
    );
    final data = jsonDecode(res.body);
    if (res.statusCode == 200) {
      token = data['token'];
      currentUser = UserModel.fromJson(data['data'], 'siswa');
      return {'success': true, 'role': 'siswa'};
    }
    return {'success': false, 'message': data['message']};
  }

  static void logout() {
    token = null;
    currentUser = null;
  }

  static Future<List<Siswa>> getSiswa() async {
    final res = await http.get(Uri.parse('$baseUrl/siswa'), headers: headers);
    final List data = jsonDecode(res.body);
    return data.map((e) => Siswa.fromJson(e)).toList();
  }

  static Future<void> addSiswa(Siswa siswa) async {
    await http.post(Uri.parse('$baseUrl/siswa'),
        headers: headers, body: jsonEncode(siswa.toJson()));
  }

  static Future<void> updateSiswa(int id, Siswa siswa) async {
    await http.put(Uri.parse('$baseUrl/siswa/$id'),
        headers: headers, body: jsonEncode(siswa.toJson()));
  }

  static Future<void> deleteSiswa(int id) async {
    await http.delete(Uri.parse('$baseUrl/siswa/$id'), headers: headers);
  }

  static Future<List<JenisCatatan>> getJenisCatatan(String tipe) async {
    final res = await http.get(
        Uri.parse('$baseUrl/jenis_catatan/$tipe'), headers: headers);
    final List data = jsonDecode(res.body);
    return data.map((e) => JenisCatatan.fromJson(e)).toList();
  }

  static Future<List<JenisCatatan>> getAllJenisCatatan() async {
    final res = await http.get(Uri.parse('$baseUrl/jenis_catatan'), headers: headers);
    final List data = jsonDecode(res.body);
    return data.map((e) => JenisCatatan.fromJson(e)).toList();
  }

  static Future<List<CatatanSiswa>> getCatatanSiswa(int idSiswa) async {
    final res = await http.get(
        Uri.parse('$baseUrl/catatan/siswa/$idSiswa'), headers: headers);
    final List data = jsonDecode(res.body);
    return data.map((e) => CatatanSiswa.fromJson(e)).toList();
  }

  static Future<List<CatatanSiswa>> getAllCatatan() async {
    final res = await http.get(Uri.parse('$baseUrl/catatan'), headers: headers);
    final List data = jsonDecode(res.body);
    return data.map((e) => CatatanSiswa.fromJson(e)).toList();
  }

  static Future<Map<String, dynamic>> getPoinSiswa(int idSiswa) async {
    final res = await http.get(
        Uri.parse('$baseUrl/poin/siswa/$idSiswa'), headers: headers);
    return jsonDecode(res.body);
  }

  static Future<bool> addCatatan(Map<String, dynamic> data) async {
    final res = await http.post(Uri.parse('$baseUrl/catatan'),
        headers: headers, body: jsonEncode(data));
    return res.statusCode == 200;
  }

  static Future<bool> deleteCatatan(int id) async {
    final res = await http.delete(
        Uri.parse('$baseUrl/catatan/$id'), headers: headers);
    return res.statusCode == 200;
  }
}