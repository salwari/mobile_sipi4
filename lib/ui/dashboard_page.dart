import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../helpers/api_gedung.dart';
import 'gedung_page.dart';
import 'package:mobile_sipi4/helpers/user_info.dart';
import 'package:mobile_sipi4/ui/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardPage extends StatefulWidget {
  final int role;
  
  const DashboardPage({Key? key, required this.role}) : super(key: key);

  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String username = '';
  final ApiService _apiService = ApiService();
  late YoutubePlayerController _youtubeController;

  final List<Map<String, dynamic>> gedungMenus = [
    {'name': 'Gedung Utama', 'image': 'gedung_a.png', 'kode': 'A,B,D', 'type': 'utama'},
    {'name': 'Gedung Kuliah Bersama', 'image': 'gkb.png', 'kode': 'I,J', 'type': 'gkb'},
    {'name': 'GTIL', 'image': 'gtil.png', 'kode': 'I', 'type': 'gtil'},
  ];

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _youtubeController = YoutubePlayerController(
      initialVideoId: 'zwAL-mcjDvM',
      flags: YoutubePlayerFlags(
        autoPlay: true,
        mute: true,
      ),
    );
  }

  void _loadUserData() async {
    try {
      final userData = await _apiService.getUserProfile();
      setState(() {
        username = userData['username'];
      });
    } catch (e) {
      print('Error loading user data: $e');
    }
  }

  void _logout() async {
    await UserInfo().logout();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
  );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard SIPI4'),
        backgroundColor: Colors.blue,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Image.asset('assets/images/logo.png', height: 40),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.logout),
                  onPressed: _logout,
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hi, $username!',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // YouTube Video
            Container(
              height: 200,
              child: YoutubePlayer(
                controller: _youtubeController,
                showVideoProgressIndicator: true,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Pilih Gedung',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // Horizontal scroll menu
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: gedungMenus.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Gedung(
                            gedungData: gedungMenus[index],
                            role: widget.role,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      width: 150,
                      margin: const EdgeInsets.only(right: 16),
                      child: Column(
                        children: [
                          Container(
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: AssetImage('assets/images/${gedungMenus[index]['image']}'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            gedungMenus[index]['name'],
                            style: const TextStyle(fontSize: 14),
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}