import 'package:flutter/material.dart';
import 'package:mobile_sipi4/model/peminjaman.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
class DetailJadwalPage extends StatelessWidget {
  final Peminjaman peminjaman;
  const DetailJadwalPage({super.key, required this.peminjaman});

  @override
  Widget build(BuildContext context) {
    // Alamat URL gambar berkas di server backend CI4
    String urlBerkas = "http://10.0.2.2:8080/uploads/berkas/${peminjaman.scanBerkas}";
    bool isPdf = peminjaman.scanBerkas != null && peminjaman.scanBerkas!.toLowerCase().endsWith('.pdf');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Jadwal'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xff112653),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'Detail Jadwal',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),
              
              // Menampilkan Gambar Scan Dokumen untuk diperiksa Validitasnya oleh Admin/Satpam
              Container(
                height: 400,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    urlBerkas,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      // Tampilan pengganti jika file gambar tidak ditemukan atau rusak
                      return const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.broken_image, size: 50, color: Colors.grey),
                            SizedBox(height: 8),
                            Text('Berkas belum diunggah / tidak ditemukan', style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // Blok Informasi Detail Teks Peminjaman
              _buildDetailRow('Nama Ruangan', peminjaman.namaRuangan),
              _buildDetailRow('Nomor Ruangan', peminjaman.nomorRuangan),
              _buildDetailRow('Tanggal Pelaksanaan', peminjaman.tanggal),
              _buildDetailRow('Jam Pelaksanaan', peminjaman.jam),
              _buildDetailRow('Nama Kegiatan', peminjaman.namaKegiatan),
              _buildDetailRow('Nama Penanggungjawab', peminjaman.penanggungJawab),
              _buildDetailRow('Nama Organisasi', peminjaman.namaOrganisasi),
              _buildDetailRow('No. WA Penanggungjawab', peminjaman.noWa),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label:',
            style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 2),
          Text(
            value ?? '-',
            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Divider(color: Colors.white24),
        ],
      ),
    );
  }
}