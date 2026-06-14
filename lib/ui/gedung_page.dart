import 'package:flutter/material.dart';
import '../helpers/api_gedung.dart';
import 'gedung_form.dart';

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
  final ApiService _apiService = ApiService();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _setupTabs();
    _loadRuanganData();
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
        final data = await _apiService.getGedungByKodeAndLantai(kode, lantai);
        ruanganData[tabs[i]] = data;
      } catch (e) {
        print('Error loading data for ${tabs[i]}: $e');
        ruanganData[tabs[i]] = [];
      }
    }

    setState(() {
      isLoading = false;
    });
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
      return index < 2 ? 'I' : 'J';
    } else {
      return 'I';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.gedungData['name']),
        backgroundColor: Colors.blue,
        actions: widget.role == 2
            ? [
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FormRuanganScreen(
                          role: widget.role,
                          kode: _getKodeFromTab(selectedTab),
                          lantai: _getLantaiFromTab(selectedTab),
                          isEditing: false,
                        ),
                      ),
                    ).then((_) => _loadRuanganData());
                  },
                ),
              ]
            : null,
      ),
      body: Column(
        children: [
          // Tab Bar
          Container(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: tabs.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedTab = index;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: selectedTab == index ? Colors.blue : Colors.grey,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        tabs[index],
                        style: TextStyle(
                          color: selectedTab == index ? Colors.blue : Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          // Ruangan List
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: ruanganData[tabs[selectedTab]]?.length ?? 0,
                    itemBuilder: (context, index) {
                      final ruangan = ruanganData[tabs[selectedTab]]![index];
                      return Card(
                        margin: const EdgeInsets.all(8.0),
                        child: ListTile(
                          title: Text(ruangan['nama']),
                          subtitle: Text(ruangan['nomor']),
                          trailing: widget.role == 1
                              ? IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => FormRuanganScreen(
                                          role: widget.role,
                                          ruanganData: ruangan,
                                          isEditing: true,
                                          kode: _getKodeFromTab(selectedTab),
                                          lantai: _getLantaiFromTab(selectedTab),
                                        ),
                                      ),
                                    ).then((_) => _loadRuanganData());
                                  },
                                )
                              : (widget.role == 2
                                  ? IconButton(
                                      icon: const Icon(Icons.book_online),
                                      onPressed: () {
                                        // Redirect ke form peminjaman
                                        Navigator.pushNamed(
                                          context,
                                          '/peminjaman',
                                          arguments: ruangan,
                                        );
                                      },
                                    )
                                  : null),
                          onTap: widget.role == 2
                              ? () {
                                  Navigator.pushNamed(
                                    context,
                                    '/peminjaman',
                                    arguments: ruangan,
                                  );
                                }
                              : null,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}