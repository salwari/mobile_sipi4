import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mobile_sipi4/helpers/api_url.dart';
import 'package:mobile_sipi4/ui/app_input.dart';
import 'package:mobile_sipi4/ui/jadwal_page.dart';

class PeminjamanPage extends StatefulWidget {
  final Map<String, dynamic> ruanganData;
  const PeminjamanPage({Key? key, required this.ruanganData}) : super(key: key);
  @override
  State<PeminjamanPage> createState() => _PeminjamanPageState();
}

class _PeminjamanPageState extends State<PeminjamanPage> {
  final namaCtrl = TextEditingController();
  final nomorCtrl = TextEditingController();
  final tglCtrl = TextEditingController();
  final jamCtrl = TextEditingController();
  final kegiatanCtrl = TextEditingController();
  final penanggungCtrl = TextEditingController();
  final orgCtrl = TextEditingController();
  final waCtrl = TextEditingController();
  
  String? _filePath; // Ubah ke String agar lebih stabil di semua platform
  bool _isLoading = false;

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom, 
      allowedExtensions: ['pdf']
    );
    
    if (result != null && result.files.single.path != null) {
      setState(() {
        _filePath = result.files.single.path;
      });
    }
  }

  Future<void> submit() async {
    if (_filePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pilih file PDF terlebih dahulu!')));
      return;
    }

    setState(() => _isLoading = true);

    try {
      var request = http.MultipartRequest('POST', Uri.parse('${ApiUrl.baseUrl}/peminjaman/submit_all'));
      request.fields.addAll({
        'nama_ruangan': namaCtrl.text, 'nomor_ruangan': nomorCtrl.text,
        'tanggal': tglCtrl.text, 'jam': jamCtrl.text,
        'nama_kegiatan': kegiatanCtrl.text, 'penanggung_jawab': penanggungCtrl.text,
        'nama_organisasi': orgCtrl.text, 'no_wa': waCtrl.text,
      });
      
      request.files.add(await http.MultipartFile.fromPath('scan_berkas', _filePath!));

      var response = await request.send();
      
      if (response.statusCode == 200) {
        final prefs = await SharedPreferences.getInstance();
        int role = prefs.getInt('role') ?? 0;
        if (!mounted) return;
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => JadwalPage(currentRole: role)), (route) => false);
      } else {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Server Error: ${response.statusCode}')));
      }
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formulir Peminjaman')),
      body: _isLoading ? const Center(child: CircularProgressIndicator()) : Container(
        color: const Color(0xff112653),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AppInput(label: 'Tempat:', hint: 'Nama Ruangan', controller: namaCtrl),
            AppInput(label: 'No. Ruangan:', hint: 'Nomor Ruangan', controller: nomorCtrl),
            AppInput(label: 'Waktu:', hint: 'Tanggal', controller: tglCtrl),
            AppInput(label: 'Jam:', hint: '09:00', controller: jamCtrl),
            AppInput(label: 'Kegiatan:', hint: 'Nama Kegiatan', controller: kegiatanCtrl),
            AppInput(label: 'Penanggungjawab:', hint: 'Nama Lengkap', controller: penanggungCtrl),
            AppInput(label: 'Organisasi:', hint: 'Nama Organisasi', controller: orgCtrl),
            AppInput(label: 'No. WA:', hint: 'WhatsApp', controller: waCtrl),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _pickFile, 
              child: Text(_filePath == null ? 'Pilih PDF +' : 'File Terpilih: PDF')
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: submit, 
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xffffb000)), 
              child: const Text('Ajukan')
            ),
          ],
        ),
      ),
    );
  }
}