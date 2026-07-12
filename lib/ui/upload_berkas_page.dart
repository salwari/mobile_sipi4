import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:mobile_sipi4/helpers/api_url.dart';

class UploadBerkasPage extends StatefulWidget {
  final int id;
  const UploadBerkasPage({super.key, required this.id});
  @override
  State<UploadBerkasPage> createState() => _UploadBerkasPageState();
}

class _UploadBerkasPageState extends State<UploadBerkasPage> {
  Future<void> _upload() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['pdf']);
    if (result == null) return;
    
    var request = http.MultipartRequest('POST', Uri.parse('${ApiUrl.baseUrl}/upload/berkas/${widget.id}'));
    request.files.add(await http.MultipartFile.fromPath('scan_berkas', result.files.single.path!));
    
    var response = await request.send();
    if (response.statusCode == 200) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Berkas')),
      body: Center(
        child: ElevatedButton(
          onPressed: _upload,
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xffffb000)),
          child: const Text('Add document +'),
        ),
      ),
    );
  }
}