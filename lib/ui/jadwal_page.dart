import 'package:flutter/material.dart';
// import 'package:mobile_sipi4/helpers/api_service.dart';

class JadwalPage extends StatelessWidget {
  const JadwalPage({super.key});

    final List<Map<String, String>> jadwalDummy = const [
    {
      'tanggal': '11.11.2025',
      'ruangan': 'Ruang Kelas IL2',
      'jam': '07.00 - 15.00 WIB',
      'gedung': 'GTI',
    },
    {
      'tanggal': '11.11.2025',
      'ruangan': 'Ruang Kelas IL2',
      'jam': '07.00 - 15.00 WIB',
      'gedung': 'GTI',
    },
    {
      'tanggal': '11.11.2025',
      'ruangan': 'Ruang Kelas IL2',
      'jam': '07.00 - 15.00 WIB',
      'gedung': 'GTI',
    },
  ];

  // @override
  // State<JadwalPage> createState() => _JadwalPageState();


// class _JadwalPageState extends State<JadwalPage> {
//   late Future<List<dynamic>> jadwalFuture;

//   @override
//   void initState() {
//     super.initState();
//     jadwalFuture = ApiService.getJadwal();
//   }
 @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hi, Username!',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: const Text('Dashboard'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xffffb000),
                      ),
                      child: const Text('Jadwal'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search by date',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: const Color(0xffeeeeee),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: ListView.builder(
                  itemCount: jadwalDummy.length,
                  itemBuilder: (context, index) {
                    final item = jadwalDummy[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xffffb000),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${item['tanggal']}\n${item['ruangan']}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Text(
                            '${item['jam']}\n${item['gedung']}',
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                          const Icon(Icons.chevron_right),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Opacity(
//             opacity: 0.25,
//             child: Image.asset(
//               'assets/bg_kampus.jpg',
//               width: double.infinity,
//               height: double.infinity,
//               fit: BoxFit.cover,
//             ),
//           ),
//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(18),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Hi, Username!',
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                   ),
//                   const SizedBox(height: 20),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: OutlinedButton(
//                           onPressed: () {},
//                           child: const Text('Dashboard'),
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       Expanded(
//                         child: ElevatedButton(
//                           onPressed: () {},
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Color(0xffffb000),
//                           ),
//                           child: const Text('Jadwal'),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 14),
//                   TextField(
//                     decoration: InputDecoration(
//                       hintText: 'Search by date',
//                       prefixIcon: const Icon(Icons.search),
//                       filled: true,
//                       fillColor: Colors.white,
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(20),
//                         borderSide: BorderSide.none,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   Expanded(
//                     child: FutureBuilder<List<dynamic>>(
//                       future: jadwalFuture,
//                       builder: (context, snapshot) {
//                         if (snapshot.connectionState == ConnectionState.waiting) {
//                           return const Center(child: CircularProgressIndicator());
//                         }

//                         if (snapshot.hasError) {
//                           return const Center(child: Text('Gagal memuat jadwal'));
//                         }

//                         final data = snapshot.data ?? [];

//                         return ListView.builder(
//                           itemCount: data.length,
//                           itemBuilder: (context, index) {
//                             final item = data[index];

//                             return Container(
//                               margin: const EdgeInsets.only(bottom: 10),
//                               padding: const EdgeInsets.all(12),
//                               decoration: BoxDecoration(
//                                 color: const Color(0xffffb000),
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Row(
//                                 children: [
//                                   Expanded(
//                                     child: Text(
//                                       '${item['tanggal']}\n${item['nama_ruangan']}',
//                                       style: const TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ),
//                                   Text(
//                                     '${item['jam_mulai']} - ${item['jam_selesai']}\n${item['kode_gedung']}',
//                                     textAlign: TextAlign.right,
//                                     style: const TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       fontSize: 12,
//                                     ),
//                                   ),
//                                   const Icon(Icons.chevron_right),
//                                 ],
//                               ),
//                             );
//                           },
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }