import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/auth_viewmodel.dart';
import 'viewmodels/siswa_viewmodel.dart';
import 'viewmodels/jenis_catatan_viewmodel.dart';
import 'viewmodels/catatan_viewmodel.dart';
import 'views/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => SiswaViewModel()),
        ChangeNotifierProvider(create: (_) => JenisCatatanViewModel()),
        ChangeNotifierProvider(create: (_) => CatatanViewModel()),
      ],
      child: MaterialApp(
        title: 'ZiePoint SMKN 1 Cianjur',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A237E)),
          useMaterial3: true,
        ),
        home: const LoginPage(),
      ),
    );
  }
}