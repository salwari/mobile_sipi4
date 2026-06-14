// import 'dart:io';
// import 'package:mobile_sipi4/helpers/api_service.dart';
// import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class UploadBerkasPage extends StatefulWidget {
  const UploadBerkasPage({super.key});

  @override
  State<UploadBerkasPage> createState() => _UploadBerkasPageState();
}

class _UploadBerkasPageState extends State<UploadBerkasPage> {
  // File? selectedFile;

  Future<void> pickAndUpload() async {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Preview saja, belum sambung ke database'),
    ),
    );
    // final FilePickerResult? result = await FilePicker.platform.pickFiles(
    //   type: FileType.custom,
    //   allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
    // );

    // if (result == null) return;

    // final String? path = result.files.single.path;

    // if (path == null) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(content: Text('File tidak ditemukan')),
    //   );
    //   return;
    // }

    // setState(() {
    //   selectedFile = File(path);
    // });

    // ScaffoldMessenger.of(context).showSnackBar(
    //   SnackBar(
    //     content: Text('File dipilih: ${result.files.single.name}'),
    //   ),
    // );

    // Kalau sudah punya API upload, aktifkan bagian ini:
    /*
    final success = await ApiService.uploadBerkas(selectedFile!);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(success ? 'Upload berhasil' : 'Upload gagal'),
      ),
    );
    */
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Berkas'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: const Color(0xff112653),
            padding: const EdgeInsets.all(14),
            child: const Text(
              'Upload Berkas',
              style: TextStyle(
                color: Color(0xffffb000),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.upload, size: 80),
                  const SizedBox(height: 14),
                  const Text(
                    'Upload your scan\ndocument here',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Only supporting PDF, JPG, PNG, MAX 10 MB',
                    style: TextStyle(fontSize: 10),
                  ),
                  const SizedBox(height: 30),
                  // if (selectedFile != null)
                  //   Padding(
                  //     padding: const EdgeInsets.only(bottom: 16),
                  //     child: Text(
                  //       selectedFile!.path.split('/').last,
                  //       textAlign: TextAlign.center,
                  //       style: const TextStyle(fontSize: 12),
                  //     ),
                  //   ),
                  ElevatedButton.icon(
                    onPressed: pickAndUpload,
                    icon: const Icon(Icons.add),
                    label: const Text('Add document'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffffc145),
                      foregroundColor: Colors.black,
                      minimumSize: const Size(180, 42),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}