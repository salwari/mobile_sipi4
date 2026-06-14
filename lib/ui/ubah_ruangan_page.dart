import 'package:flutter/material.dart';
// import 'package:mobile_sipi4/helpers/api_service.dart';
import 'app_input.dart';

class UbahRuanganPage extends StatefulWidget {
  const UbahRuanganPage({super.key});

  @override
  State<UbahRuanganPage> createState() => _UbahRuanganPageState();
}

class _UbahRuanganPageState extends State<UbahRuanganPage> {
  final namaCtrl = TextEditingController();
  final nomorCtrl = TextEditingController();
  final kodeCtrl = TextEditingController();
  final lantaiCtrl = TextEditingController();

  // bool loading = false;

  // Future<void> submit() async {
  //   setState(() => loading = true);

  //   final success = await ApiService.ubahRuangan(
  //     namaRuangan: namaCtrl.text,
  //     nomorRuangan: nomorCtrl.text,
  //     kodeGedung: kodeCtrl.text,
  //     lantai: lantaiCtrl.text,
  //   );

  //   setState(() => loading = false);

  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: Text(success ? 'Ruangan berhasil diubah' : 'Gagal mengubah ruangan'),
  //     ),
  //   );
  // }
  void submit() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Preview saja, data belum dikirim ke database'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Ubah Ruangan'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: const Color(0xff112653),
            padding: const EdgeInsets.all(14),
            child: const Text(
              'Formulir Ubah Ruangan',
              style: TextStyle(
                color: Color(0xffffb000),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  AppInput(label: 'Nama Ruangan:', hint: 'Nama Ruangan', controller: namaCtrl),
                  AppInput(label: 'Nomor Ruangan:', hint: 'Nomor Ruangan', controller: nomorCtrl),
                  AppInput(label: 'Kode Gedung:', hint: 'Kode Gedung', controller: kodeCtrl),
                  AppInput(label: 'Lantai:', hint: 'Lantai', controller: lantaiCtrl),
                  const SizedBox(height: 6),
                  ElevatedButton(
                    onPressed: submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffffb000),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(90, 34),
                    ),
                    child: const Text('Ubah'),
                  ),
                ],
                //   AppInput(label: 'Nama Ruangan:', hint: 'Nama Ruangan', controller: namaCtrl),
                //   AppInput(label: 'Nomor Ruangan:', hint: 'Nomor Ruangan', controller: nomorCtrl),
                //   AppInput(label: 'Kode Gedung:', hint: 'Kode Gedung', controller: kodeCtrl),
                //   AppInput(label: 'Lantai:', hint: 'Lantai', controller: lantaiCtrl),
                //   const SizedBox(height: 6),
                //   ElevatedButton(
                //     onPressed: loading ? null : submit,
                //     style: ElevatedButton.styleFrom(
                //       backgroundColor: const Color(0xffffb000),
                //       foregroundColor: Colors.white,
                //       minimumSize: const Size(90, 34),
                //     ),
                //     child: Text(loading ? 'Loading...' : 'Ubah'),
                //   ),
                // ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}