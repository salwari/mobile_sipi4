import 'package:flutter/material.dart';
import 'package:mobile_sipi4/ui/ubah_ruangan_page.dart';
import 'package:mobile_sipi4/ui/upload_berkas.dart';
import 'package:mobile_sipi4/ui/jadwal_page.dart';
import 'package:mobile_sipi4/ui/peminjaman_page.dart';

import 'package:mobile_sipi4/helpers/user_info.dart';
import 'package:mobile_sipi4/ui/login_page.dart';
import 'package:mobile_sipi4/ui/dashboard_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  Widget page = const Scaffold(
    body: Center(
      child: CircularProgressIndicator(),
    ),
  );

  @override
  void initState() {
    super.initState();
    isLogin();
  }


  void isLogin() async {
    var token = await UserInfo().getToken();
    
    if (token != null) {
      setState(() {
        page = const DashboardPage(role: 1); // Ganti dengan role yang sesuai jika diperlukan
      });
    } 
    else {
      setState(() {
        page = const LoginPage();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Peminjaman Ruangan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: page, 

    );
  }
}