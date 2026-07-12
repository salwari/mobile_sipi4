import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:mobile_sipi4/helpers/api_gedung.dart';
import 'gedung_page.dart';
import 'package:mobile_sipi4/helpers/user_info.dart';
import 'package:mobile_sipi4/ui/login_page.dart';
import 'package:mobile_sipi4/ui/gedung_form.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardPage extends StatefulWidget {
  final int role;

  const DashboardPage({Key? key, required this.role}) : super(key: key);

  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String currentTab = 'Dashboard';
  String username = 'Loading...';
  final ApiGedung _apiGedung = ApiGedung();
  late YoutubePlayerController _youtubeController;

  final List<Map<String, dynamic>> gedungMenus = [
    {
      'name': 'Gedung Utama Politeknik Negeri Cilacap',
      'image': 'gedung_a.png',
      'type': 'utama',
      'kode': 'A,B,D', 
      'lantai': null,    
    },
    {
      'name': 'Gedung Kuliah Bersama (GKB)',
      'image': 'gkb.png',
      'type': 'gkb',
      'kode': 'I,J',
      'lantai': 1,
    },
    {
      'name': 'Gedung Teknik Informatika dan Lingkungan (GTIL)',
      'image': 'gtil.png',
      'type': 'gtil',
      'kode': 'I',
      'lantai': 2,
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadUsername();
    _youtubeController = YoutubePlayerController(
      initialVideoId: 'zwAL-mcjDvM',
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: true,
        loop: true,
      ),
    );
  }

  @override
  void dispose() {
    _youtubeController.dispose();
    super.dispose();
  }

  void _loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      username = prefs.getString('username') ?? 'Username'; 
    });
  }

  void _logout() async {
    await UserInfo().logout();
    Navigator.pushAndRemoveUntil(context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  void _navigateToPeminjaman() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
          content: Text('Fitur Ajukan Peminjaman akan segera hadir')),
    );
  }

  void _navigateToTambahRuangan() {
    Navigator.push(context,
      MaterialPageRoute(
        builder: (context) => const RuanganForm(
          role: 0, kode: 'A', lantai: 1, isEditing: false, ruanganData: null,
        ),
      ),
    );
  }

  void _navigateToGedung(Map<String, dynamic> gedung) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Gedung(
          gedungData: gedung, 
          role: widget.role,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryDarkBlue = Color.fromARGB(255, 19, 39, 94); 
    const Color accentOrange = Color(0xFFF9A825);  
    return Scaffold(
      extendBodyBehindAppBar: true, 
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
        elevation: 0, 
        leadingWidth: 0, 
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  height: 32,
                  errorBuilder: (c, o, s) => const Icon(Icons.account_circle, size: 32, color: Colors.grey),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.logout_rounded, color: Colors.black, size: 28),
                  onPressed: _logout,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/gedung_a.png', 
              fit: BoxFit.cover,
              color: Colors.white.withOpacity(0.4), 
              colorBlendMode: BlendMode.modulate,
            ),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 50, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.account_circle, 
                        size: 48,            
                        color: Colors.black,  
                      ),
                      const SizedBox(width: 12), 
                      Text(
                        'Hi, $username!',
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildNavbar(accentOrange),
                  const SizedBox(height: 24),
                  _buildVideoAndTextSection(Colors.black),
                  const SizedBox(height: 24),
                  _buildActionButtons(primaryDarkBlue),
                  const SizedBox(height: 24),
                  _buildPilihGedungSection(Colors.black),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavbar(Color accentColor) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  currentTab = 'Dashboard';
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: currentTab == 'Dashboard' ? accentColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(50),
                  boxShadow: currentTab == 'Dashboard'
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          )
                        ]
                      : null,
                ),
                child: Center(
                  child: Text(
                    'Dashboard',
                    style: TextStyle(
                      color: Colors.black, 
                      fontWeight: currentTab == 'Dashboard' ? FontWeight.bold : FontWeight.normal,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  currentTab = 'Jadwal';
                });
                // TODO: Arahkan atau switch ke halaman Jadwal
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: currentTab == 'Jadwal' ? accentColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(50),
                  boxShadow: currentTab == 'Jadwal'
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          )
                        ]
                      : null,
                ),
                child: Center(
                  child: Text(
                    'Jadwal',
                    style: TextStyle(
                      color: Colors.black, 
                      fontWeight: currentTab == 'Jadwal' ? FontWeight.bold : FontWeight.normal,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoAndTextSection(Color textColor) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9), // Sedikit transparan
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15), topRight: Radius.circular(15)),
            child: SizedBox(
              height: 200,
              width: double.infinity,
              child: YoutubePlayer(
                controller: _youtubeController,
                showVideoProgressIndicator: true,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Politeknik Negeri Cilacap (PNC) merupakan kampus negeri yang berada di Kabupaten Cilacap dan sudah memiliki 13 program studi.',
              style: TextStyle(fontSize: 15, color: textColor),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(Color buttonColor) {
    bool isAsistenAkademik = widget.role == 1; // Menyesuaikan role kamu
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: _navigateToPeminjaman,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8), // Padding dalam biar responsif tanpa mengunci height
              decoration: BoxDecoration(
                color: buttonColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min, // Agar membungkus konten dengan pas
                children: const [
                  Icon(Icons.login_rounded, color: Colors.white, size: 36),
                  SizedBox(height: 8),
                  Text(
                    'Ajukan\nPeminjaman',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (isAsistenAkademik) ...[
          const SizedBox(width: 16),
          Expanded(
            child: InkWell(
              onTap: _navigateToTambahRuangan,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                decoration: BoxDecoration(
                  color: buttonColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.add_circle_outline, color: Colors.white, size: 36),
                    SizedBox(height: 8),
                    Text(
                      'Tambah Data\nRuangan',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildActionButtonItem(
    String title, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 150,
        height: 100,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(0, 2))
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 36),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPilihGedungSection(Color textColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: LayoutBuilder(
            builder: (context, constraints) {
              double screenWidth = MediaQuery.of(context).size.width - 32; 
              double calculatedWidth = (screenWidth - 32) / gedungMenus.length;
              double finalWidth = calculatedWidth < 170 ? 170 : calculatedWidth;
              return Row(
                children: List.generate(gedungMenus.length, (index) {
                  final gedung = gedungMenus[index];
                  return GestureDetector(
                    onTap: () => _navigateToGedung(gedung),
                    child: Container(
                      width: finalWidth, // Lebar responsif dengan batas minimum 170
                      height: 220,
                      margin: EdgeInsets.only(
                        right: index == gedungMenus.length - 1 ? 0 : 16, // Jarak antar kartu
                        bottom: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 3,
                            offset: const Offset(0, 2),
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: CircleAvatar(
                              radius: 55,
                              backgroundColor: Colors.transparent,
                              backgroundImage: AssetImage('assets/images/${gedung['image']}'),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12.0),
                            child: Text(
                              gedung['name'] ?? 'Nama Gedung',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              );
            },
          ),
        ),
      ],
    );
  }
}