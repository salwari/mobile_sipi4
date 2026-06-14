import 'package:flutter/material.dart';
import '../helpers/api_gedung.dart';

class FormRuanganScreen extends StatefulWidget {
  final int role;
  final Map<String, dynamic>? ruanganData;
  final bool isEditing;
  final String kode;
  final int lantai;

  const FormRuanganScreen({
    Key? key,
    required this.role,
    this.ruanganData,
    required this.isEditing,
    required this.kode,
    required this.lantai,
  }) : super(key: key);

  @override
  _FormRuanganScreenState createState() => _FormRuanganScreenState();
}

class _FormRuanganScreenState extends State<FormRuanganScreen> {
  final _formKey = GlobalKey<FormState>();
  final ApiService _apiService = ApiService();
  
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
    _selectedKode = widget.ruanganData?['kode'] ?? widget.kode;
    _selectedLantai = widget.ruanganData?['lantai'] ?? widget.lantai;
  }
  
  @override
  void dispose() {
    _namaController.dispose();
    _nomorController.dispose();
    super.dispose();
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
          await _apiService.updateRuangan(widget.ruanganData!['id'], data);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Ruangan berhasil diupdate')),
          );
        } else {
          await _apiService.createRuangan(data);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Ruangan berhasil ditambahkan')),
          );
        }
        Navigator.pop(context, true);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditing ? 'Edit Ruangan' : 'Tambah Ruangan'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Ruangan',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama ruangan tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nomorController,
                decoration: const InputDecoration(
                  labelText: 'Nomor Ruangan',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nomor ruangan tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedKode,
                decoration: const InputDecoration(
                  labelText: 'Kode Gedung',
                  border: OutlineInputBorder(),
                ),
                items: kodeOptions.map((String kode) {
                  return DropdownMenuItem<String>(
                    value: kode,
                    child: Text(kode),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedKode = newValue!;
                  });
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                value: _selectedLantai,
                decoration: const InputDecoration(
                  labelText: 'Lantai',
                  border: OutlineInputBorder(),
                ),
                items: List.generate(5, (index) => index + 1).map((int lantai) {
                  return DropdownMenuItem<int>(
                    value: lantai,
                    child: Text('Lantai $lantai'),
                  );
                }).toList(),
                onChanged: (int? newValue) {
                  setState(() {
                    _selectedLantai = newValue!;
                  });
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _saveRuangan,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text(widget.isEditing ? 'Update' : 'Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}