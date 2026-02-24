import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {
        'nama': 'Apel',
        'keterangan': 'Buah segar berwarna merah',
        'icon': Icons.apple,
        'warna': Colors.red,
      },
      {
        'nama': 'Pisang',
        'keterangan': 'Buah manis berwarna kuning',
        'icon': Icons.emoji_food_beverage,
        'warna': Colors.yellow[700],
      },
      {
        'nama': 'Anggur',
        'keterangan': 'Buah kecil berwarna ungu',
        'icon': Icons.spa,
        'warna': Colors.purple,
      },
      {
        'nama': 'Semangka',
        'keterangan': 'Buah besar berwarna hijau',
        'icon': Icons.eco,
        'warna': Colors.green,
      },
      {
        'nama': 'Jeruk',
        'keterangan': 'Buah segar berwarna oranye',
        'icon': Icons.circle,
        'warna': Colors.orange,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Buah'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: item['warna'],
                child: Icon(item['icon'], color: Colors.white),
              ),
              title: Text(
                item['nama'],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(item['keterangan']),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          );
        },
      ),
    );
  }
}
