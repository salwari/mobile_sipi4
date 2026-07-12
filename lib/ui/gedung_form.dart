import 'package:flutter/material.dart';
import 'package:mobile_sipi4/helpers/api_gedung.dart';
import 'package:mobile_sipi4/helpers/user_info.dart';
import 'package:mobile_sipi4/ui/login_page.dart';

class RuanganForm extends StatefulWidget {
  final int role;
  final Map<String, dynamic>? ruanganData;
  final bool isEditing;
  final String kode;
  final int lantai;

  const RuanganForm({
    Key? key,
    required this.role,
    this.ruanganData,
    required this.isEditing,
    required this.kode,
    required this.lantai,
  }) : super(key: key);

  @override
  _RuanganFormState createState() => _RuanganFormState();
}

class _RuanganFormState extends State<RuanganForm> {
  final _formKey = GlobalKey<FormState>();
  final ApiGedung _apiGedung = ApiGedung();
  
  late TextEditingController _namaController;
  late TextEditingController _nomorController;
  late String _selectedKode;
  late int _selectedLantai;
  
  final List<String> kodeOptions = ['A', 'B', 'D', 'I', 'J'];
  
  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.ruanganData?['nama'] ?? '');
    _nomorController = TextEditingController(text: widget.ruanganData?['nomor'] ?? '');
    _selectedKode = widget.ruanganData?['kode']?.toString() ?? widget.kode;
    var rawLantai = widget.ruanganData?['lantai'];
    if (rawLantai != null) {
      _selectedLantai = rawLantai is int ? rawLantai : (int.tryParse(rawLantai.toString()) ?? widget.lantai);
    } else {
      _selectedLantai = widget.lantai;
    }

    if (_selectedLantai < 1 || _selectedLantai > 5) {
      _selectedLantai = 1;
    }

    if (!kodeOptions.contains(_selectedKode)) {
      kodeOptions.add(_selectedKode);
    }
  }
  
  @override
  void dispose() {
    _namaController.dispose();
    _nomorController.dispose();
    super.dispose();
  }

  void _logout() {
    UserInfo().logout();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }
  
  Future<void> _saveRuangan() async {
    if (_formKey.currentState!.validate()) {
      final data = {
        'nama': _namaController.text,
        'nomor': _nomorController.text,
        'kode': _selectedKode,
        'lantai': _selectedLantai,
      };
      
      try {
        if (widget.isEditing) {
          final id = widget.ruanganData!['id'];
          await _apiGedung.updateRuangan(id, data);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Ruangan berhasil diupdate')),
            );
            Navigator.pop(context, {'refresh': true, 'kode': _selectedKode, 'lantai': _selectedLantai});
          }
        } else {
          final response = await _apiGedung.createRuangan(data);
    
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Ruangan berhasil ditambahkan')),
          );
          Navigator.pop(context, {
            'refresh': true,
          });
        }
      }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $e')),
          );
        }
      }
    }
  }

  Future<void> _deleteRuangan() async {
    bool confirmDelete = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Ruangan', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Apakah Anda yakin ingin menghapus ruangan ini secara permanen?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    ) ?? false;

    if (confirmDelete) {
      try {
        final id = widget.ruanganData!['id'];
        await _apiGedung.deleteRuangan(id); 
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Ruangan berhasil dihapus')),
          );
          Navigator.pop(context, {'refresh': true, 'kode': _selectedKode, 'lantai': _selectedLantai});
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error saat menghapus: $e')),
          );
        }
      }
    }
  }

  InputDecoration _buildCustomInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w500),
      filled: true,
      fillColor: const Color(0xFFE5E5E5), 
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none, 
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget _buildLabelForm(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black, size: 26),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (widget.isEditing)
            IconButton(
              icon: const Icon(Icons.delete_forever_rounded, color: Colors.red, size: 28),
              onPressed: _deleteRuangan,
            ),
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
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              color: const Color(0xFF1E293B), // Biru gelap
              child: Text(
                widget.isEditing ? 'Formulir Edit Ruangan' : 'Formulir Tambah Ruangan',
                style: const TextStyle(
                  color: const Color(0xFFFBBF24), // Teks Kuning Emas
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabelForm('Nama Ruangan:'),
                    TextFormField(
                      controller: _namaController,
                      decoration: _buildCustomInputDecoration('Nama Ruangan'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nama ruangan tidak boleh kosong';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    
                    _buildLabelForm('Nomor Ruangan:'),
                    TextFormField(
                      controller: _nomorController,
                      decoration: _buildCustomInputDecoration('Nomor Ruangan'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nomor ruangan tidak boleh kosong';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    
                    _buildLabelForm('Kode Gedung:'),
                    DropdownButtonFormField<String>(
                      value: _selectedKode,
                      decoration: _buildCustomInputDecoration('Kode Gedung'),
                      dropdownColor: const Color(0xFFE5E5E5),
                      icon: const Icon(Icons.arrow_drop_down_rounded, color: Colors.black, size: 30),
                      items: kodeOptions.map((String kode) {
                        return DropdownMenuItem<String>(
                          value: kode,
                          child: Text(kode, style: const TextStyle(fontWeight: FontWeight.w500)),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedKode = newValue!;
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    
                    _buildLabelForm('Lantai:'),
                    DropdownButtonFormField<int>(
                      value: _selectedLantai,
                      decoration: _buildCustomInputDecoration('Lantai'),
                      dropdownColor: const Color(0xFFE5E5E5),
                      icon: const Icon(Icons.arrow_drop_down_rounded, color: Colors.black, size: 30),
                      items: List.generate(5, (index) => index + 1).map((int lantai) {
                        return DropdownMenuItem<int>(
                          value: lantai,
                          child: Text('Lantai $lantai', style: const TextStyle(fontWeight: FontWeight.w500)),
                        );
                      }).toList(),
                      onChanged: (int? newValue) {
                        setState(() {
                          _selectedLantai = newValue!;
                        });
                      },
                    ),
                    const SizedBox(height: 35),

                    Center(
                      child: SizedBox(
                        width: 140, // Mengatur lebar tombol agar pas lonjong di tengah seperti gambar
                        height: 44,
                        child: ElevatedButton(
                          onPressed: _saveRuangan,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFBBF24), // Oranye-Kuning khas
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25), // Kapsul bulat penuh
                            ),
                          ),
                          child: Text(
                            widget.isEditing ? 'Update' : 'Tambah',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}