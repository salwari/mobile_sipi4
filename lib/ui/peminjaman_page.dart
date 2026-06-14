import 'package:flutter/material.dart';
// import 'package:mobile_sipi4/helpers/api_service.dart';
import 'app_input.dart';

class PeminjamanPage extends StatefulWidget {
  const PeminjamanPage({super.key});

  @override
  State<PeminjamanPage> createState() => _PeminjamanPageState();
}

class _PeminjamanPageState extends State<PeminjamanPage> {
  final namaRuanganCtrl = TextEditingController();
  final nomorRuanganCtrl = TextEditingController();
  final tanggalCtrl = TextEditingController();
  final jamCtrl = TextEditingController();
  final kegiatanCtrl = TextEditingController();
  final penanggungCtrl = TextEditingController();
  final organisasiCtrl = TextEditingController();
  final waCtrl = TextEditingController();

  Future<void> submit() async {
    // final success = await ApiService.ajukanPeminjaman(
    //   namaRuangan: namaRuanganCtrl.text,
    //   nomorRuangan: nomorRuanganCtrl.text,
    //   tanggal: tanggalCtrl.text,
    //   jam: jamCtrl.text,
    //   kegiatan: kegiatanCtrl.text,
    //   penanggungJawab: penanggungCtrl.text,
    //   organisasi: organisasiCtrl.text,
    //   noWa: waCtrl.text,
    // );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Preview saja, peminjaman belum dikirim')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulir Peminjaman Tempat'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xff112653),
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListView(
          children: [
            const Text(
              'Tempat:',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: AppInput(
                    label: '',
                    hint: 'Nama Ruangan',
                    controller: namaRuanganCtrl,
                    suffixIcon: Icons.info_outline,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: AppInput(
                    label: '',
                    hint: 'No. Ruangan',
                    controller: nomorRuanganCtrl,
                  ),
                ),
              ],
            ),
            AppInput(label: 'Waktu Pelaksanaan:', hint: 'Tanggal', controller: tanggalCtrl, suffixIcon: Icons.calendar_month),
            AppInput(label: 'Nama Kegiatan:', hint: 'Kegiatan', controller: kegiatanCtrl),
            AppInput(label: 'Nama Penanggungjawab:', hint: 'Nama Lengkap', controller: penanggungCtrl),
            AppInput(label: 'Nama Organisasi:', hint: 'Nama Organisasi', controller: organisasiCtrl),
            AppInput(label: 'No. WA Penanggungjawab:', hint: 'Nama WhatsApp', controller: waCtrl),
            const SizedBox(height: 12),
            Center(
              child: ElevatedButton(
                onPressed: submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffffb000),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(120, 40),
                ),
                child: const Text('Ajukan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}