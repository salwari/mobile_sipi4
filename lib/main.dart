import 'package:flutter/material.dart';
import 'package:mobile_sipi4/helpers/user_info.dart';
import 'package:mobile_sipi4/ui/login_page.dart';
import 'package:mobile_sipi4/ui/dashboard_page.dart';
import 'package:mobile_sipi4/ui/registrasi_page.dart';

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
    checkLoginStatus();
  }

  void checkLoginStatus() async {
    var token = await UserInfo().getToken();
    
    if (token != null && token.isNotEmpty) {
      setState(() {
        page = const DashboardPage(role: 1);
      });
    } else {
      setState(() {
        page = const RegistrasiPage();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIPI4 PNC',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),

      home: page,
    );
  }
}