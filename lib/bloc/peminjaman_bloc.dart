import 'dart:convert';
import 'package:mobile_sipi4/helpers/api.dart';
import 'package:mobile_sipi4/helpers/api_url.dart';
import 'package:mobile_sipi4/model/peminjaman.dart';

class PeminjamanBloc {
  static Future<List<Peminjaman>> getPeminjaman() async {
    String apiUrl = ApiUrl.listPeminjaman;
    var response = await Api().get(apiUrl);
    
    if (response.statusCode == 200) {
      var jsonObj = json.decode(response.body);
      List<dynamic> listPeminjaman = (jsonObj as Map<String, dynamic>)['data'];
      return listPeminjaman.map((item) => Peminjaman.fromJson(item)).toList();
    } else {
      throw Exception('Gagal memuat data');
    }
  }

  static Future<bool> addPeminjaman({required Peminjaman peminjaman}) async {
    String apiUrl = ApiUrl.createPeminjaman;
    var body = {
      'nama_ruangan': peminjaman.namaRuangan,
      'nomor_ruangan': peminjaman.nomorRuangan,
      'gedung': peminjaman.gedung,
      'tanggal': peminjaman.tanggal,
      'jam': peminjaman.jam,
      'nama_kegiatan': peminjaman.namaKegiatan,
      'penanggung_jawab': peminjaman.penanggungJawab,
      'nama_organisasi': peminjaman.namaOrganisasi,
      'no_wa': peminjaman.noWa,
    };
    
    var response = await Api().post(apiUrl, body);
    var jsonObj = json.decode(response.body);
    return jsonObj['status'] == true;
  }
}