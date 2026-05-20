import 'package:flutter/material.dart';

class ListViewPage extends StatelessWidget {
  final List<Map<String, dynamic>> mahasiswaList = [
    {'nama': 'Putri Ayu', 'nim': '20241011789', 'kelas': '04SIFE007'},
    {'nama': 'Indra Sucipto', 'nim': '20241011678', 'kelas': '01SIFE001'},
    {'nama': 'Alex Gozales ', 'nim': '20241011347', 'kelas': '03SIFE002'},
    {'nama': 'Sang Ayu', 'nim': '20241011678', 'kelas': '06SIFP005'},
    {'nama': 'Naura Putri', 'nim': '20241011678', 'kelas': '01SIFP003'},
    {'nama': 'Febri Luna ', 'nim': '20241011678', 'kelas': '02SIFP004'},
    {'nama': 'Raden Roro', 'nim': '20241011678', 'kelas': '04SIFP006'},
    {'nama': 'Puspita Sari', 'nim': '20241011678', 'kelas': '01SIFE002'},
    {'nama': 'Angelica ', 'nim': '20241011678', 'kelas': '01SIFE003'},
    {'nama': 'Rossa Cantika ', 'nim': '20241011678', 'kelas': '02SIFP001'},
  ];

  ListViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'List View Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: mahasiswaList.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final mahasiswa = mahasiswaList[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: Colors.blue.shade100,
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: Colors.blue.shade700,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                mahasiswa['nama']!,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text('NIM: ${mahasiswa['nim']}'),
                  Text('Kelas: ${mahasiswa['kelas']}'),
                ],
              ),
              trailing: Icon(Icons.chevron_right, color: Colors.blue.shade400),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    title: Text(mahasiswa['nama']!),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('NIM: ${mahasiswa['nim']}'),
                        const SizedBox(height: 8),
                        Text('Kelas: ${mahasiswa['kelas']}'),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Tutup'),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}