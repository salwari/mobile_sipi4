import 'package:flutter/material.dart';
import 'package:mobile_sipi4/helpers/api_gedung.dart';
import 'package:mobile_sipi4/model/gedung.dart';
import 'package:mobile_sipi4/ui/gedung_form.dart';
import 'package:mobile_sipi4/helpers/user_info.dart';
import 'package:mobile_sipi4/ui/login_page.dart';

class Gedung extends StatefulWidget {
  final Map<String, dynamic> gedungData;
  final int role;

  const Gedung({Key? key, required this.gedungData, required this.role}) : super(key: key);

  @override
  _GedungState createState() => _GedungState();
}

class _GedungState extends State<Gedung> {
  int selectedTab = 0;
  List<String> tabs = [];
  Map<String, List<dynamic>> ruanganData = {};
  final ApiGedung _apiGedung = ApiGedung();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _setupTabs();
    _loadRuanganData();
  }

  void _logout() async {
    await UserInfo().logout();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  String _getKodeFromTab(int index) {
    if (widget.gedungData['type'] == 'utama') {
      switch (index) {
        case 0: return 'A';
        case 1: return 'B';
        case 2: return 'D';
        default: return '';
      }
    } else if (widget.gedungData['type'] == 'gkb') {
      return 'I';
    } else {
      return 'J';
    }
  }

  int _getLantaiFromTab(int index) {
    if (widget.gedungData['type'] == 'utama') {
      return index == 0 ? 3 : (index == 1 ? 1 : 1);
    } else if (widget.gedungData['type'] == 'gkb') {
      return index + 1;
    } else {
      return index + 2;
    }
  }

  void _setupTabs() {
    if (widget.gedungData['type'] == 'utama') {
      tabs = ['Gedung A', 'Gedung B', 'Gedung D'];
    } else if (widget.gedungData['type'] == 'gkb') {
      tabs = ['Lantai 1', 'Lantai 2', 'Lantai 3', 'Lantai 4', 'Lantai 5'];
    } else if (widget.gedungData['type'] == 'gtil') {
      tabs = ['Lantai 2', 'Lantai 3', 'Lantai 4', 'Lantai 5'];
    }
  }

  void _loadRuanganData() async {
    setState(() {
      isLoading = true;
    });

    for (int i = 0; i < tabs.length; i++) {
      String kode = _getKodeFromTab(i);
      int lantai = _getLantaiFromTab(i);

      try {
        var rawData = await _apiGedung.getGedungByKodeAndLantai(kode, lantai);
        if (rawData.isEmpty) {
          rawData = await _apiGedung.getGedung();
        }
        
        List<MGedung> listRuangan = rawData
            .map((item) => MGedung.fromJson(item as Map<String, dynamic>))
            .toList();
        ruanganData[tabs[i]] = listRuangan;

      } catch (e) {
        ruanganData[tabs[i]] = [];
      }
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (tabs.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.gedungData['name'] ?? 'Detail Gedung')),
        body: const Center(
          child: Text('Tipe gedung tidak dikenali atau data tab kosong.'),
        ),
      );
    }
    return Scaffold(
      extendBodyBehindAppBar: true, 
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
        elevation: 0, 
        automaticallyImplyLeading: true, 
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black, size: 26),
          onPressed: () => Navigator.pop(context),
        ),
        title: null,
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
              'assets/images/${widget.gedungData['image']}', 
              fit: BoxFit.cover,
              color: Colors.white.withOpacity(0.4), 
              colorBlendMode: BlendMode.modulate,
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                Container(
                  height: 60,
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E5E5).withOpacity(0.9),
                  ),
                  child: Row(
                    children: List.generate(tabs.length, (index) {
                      bool isSelected = selectedTab == index;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedTab = index;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.symmetric(vertical: 8), 
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFFFBBF24) : Colors.transparent, 
                              borderRadius: BorderRadius.circular(50), 
                              boxShadow: isSelected ? [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                )
                              ] : null,
                            ),
                            child: Center(
                              child: Text(
                                tabs[index],
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14, 
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                Expanded(
                  child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                    itemCount: ruanganData[tabs[selectedTab]]?.length ?? 0,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    itemBuilder: (context, index) {
                      final MGedung ruangan = ruanganData[tabs[selectedTab]]![index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12.0),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFBBF24), // Oranye
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                          title: Text(
                            ruangan.nama, // Menggunakan dot notation model (ruangan.nama)
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Text(
                              ruangan.nomor, // Menggunakan dot notation model (ruangan.nomor)
                              style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: Colors.black,
                            size: 26,
                          ),
                          onTap: () {
                            if (widget.role == 0) {
                              Navigator.push(context,
                                MaterialPageRoute(
                                  builder: (context) => RuanganForm(
                                    role: widget.role, isEditing: true, kode: ruangan.kode, lantai: ruangan.lantai, ruanganData: ruangan.toJson(),
                                  ),
                                ),
                              ).then((result) {
                                if (result != null && result is Map && result['refresh'] == true) {
                                  _loadRuanganData();
                                  String targetKode = result['kode'].toString();
                                  int targetLantai = int.parse(result['lantai'].toString());
                                  for (int i = 0; i < tabs.length; i++) {
                                    if (_getKodeFromTab(i) == targetKode && _getLantaiFromTab(i) == targetLantai) {
                                      setState(() { selectedTab = i; });
                                      break;
                                    }
                                  }
                                }
                              });
                            } else if (widget.role == 2) {
                              Navigator.pushNamed(context,  '/peminjaman',  arguments: ruangan.toJson());
                            } else if (widget.role == 3) {
                              return;
                            }
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),  
        ],
      ),
    );
  }
}