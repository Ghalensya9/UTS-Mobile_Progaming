import 'package:flutter/material.dart';

void main() => runApp(GaleriApp());

class GaleriApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: GaleriGambarScreen(),
    );
  }
}

class GaleriGambarScreen extends StatelessWidget {
  // List URL gambar dari Lorem Picsum
  final List<String> images = [
    'https://picsum.photos/seed/a/150/150',
    'https://picsum.photos/seed/b/150/150',
    'https://picsum.photos/seed/c/150/150',
    'https://picsum.photos/seed/d/150/150',
    'https://picsum.photos/seed/e/150/150',
    'https://picsum.photos/seed/f/150/150',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Galeri Gambar')),
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: images.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 kolom
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 1, // kotak
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailGambarScreen(
                      imageUrl: images[index],
                    ),
                  ),
                );
              },
              child: Container(
                color: Colors.grey[300],
                child: Image.network(
                  images[index],
                  fit: BoxFit.cover,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class DetailGambarScreen extends StatelessWidget {
  final String imageUrl;
  DetailGambarScreen({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail Gambar')),
      body: Center(
        child: Image.network(
          imageUrl.replaceAll('150/150', '300/300'), // supaya tampil lebih besar
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
