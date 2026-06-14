// import 'dart:convert';
// import 'dart:io';
// import 'package:http/http.dart' as http;

// class ApiService {
//   static const String baseUrl =  'http://localhost:8080';

//   static Future<List<dynamic>> getJadwal() async {
//     final res = await http.get(Uri.parse('$baseUrl/jadwal'));

//     if (res.statusCode == 200 ){
//       return jsonDecode(res.body)['data'];
//     }
//     throw Exception('Gagal mengambil jadwal');
//   }

//   static Future<bool> ubahRuangan ({

//     required String namaRuangan,
//     required String nomorRuangan,
//     required String kodeGedung,
//     required String lantai,
//   }) async {
//     final res = await http.post(Uri.parse('$baseUrl/ruangan/update'),
//     headers: {'Content-Type': 'application/json'},
//     body: jsonEncode({
//       'nama_ruangan': namaRuangan,
//       'nomor_ruangan': nomorRuangan,
//       'kode_gedung': kodeGedung,
//       'lantai': lantai
//     }),
//     );

//     return res.statusCode == 200;
//   }
//   static Future<bool> ajukanPeminjaman({
//     required String namaRuangan,
//     required String nomorRuangan,
//     required String tanggal,
//     required String jam,
//     required String kegiatan,
//     required String penanggungJawab,
//     required String organisasi,
//     required String noWa,
//   }) async {
//     final res = await http.post(Uri.parse('$baseUrl/peminjaman'),
//     headers:{'Content-Type': 'application/json'},
//     body: jsonEncode({
//       'nama_ruangan': namaRuangan,
//       'nomor_ruangan': nomorRuangan,
//         'tanggal': tanggal,
//         'jam': jam,
//         'kegiatan': kegiatan,
//         'penanggung_jawab': penanggungJawab,
//         'organisasi': organisasi,
//         'no_wa': noWa,
//     }),
//     );
//     return res.statusCode == 201 || res.statusCode == 200;
//   }

//   static Future<bool> uploadBerkas(File file) async {
//     final request = http.MultipartRequest(
//       'POST', Uri.parse('$baseUrl/upload-berkas'),
//       );
//     request.files.add(
//       await http.MultipartFile.fromPath('berkas', file.path),
//       );
//       final response = await request.send();

//       return response.statusCode == 200 || response.statusCode == 201;
//   }
// }