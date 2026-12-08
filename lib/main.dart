
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

// MyApp
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Take Picture',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(title: 'Take Picture'),
    );
  }
}

// HomeScreen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.title});

  final String title;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // Variabel untuk menyimpan data gambar
  Uint8List? _imageFile;

  // Membuat objek ImagePicker
  final picker = ImagePicker();

  // Method untuk mengambil gambar
  Future<void> _getImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(
      source: source,
    );

    if (pickedFile != null) {
      final imageBytes = await pickedFile.readAsBytes();

      setState(() {
        _imageFile = imageBytes;
      });
    }
  }

  // Method untuk menampilkan pilihan sumber gambar
  void _showPicker() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Judul
            const ListTile(
              title: Text(
                'Image Source',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Pilihan Gallery
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () {
                Navigator.of(context).pop();
                _getImage(ImageSource.gallery);
              },
            ),

            // Pilihan Camera
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text('Camera'),
              onTap: () {
                Navigator.of(context).pop();
                _getImage(ImageSource.camera);
              },
            ),
          ],
        );
      },
    );
  }

  // Widget utama
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor:
            Theme.of(context).colorScheme.inversePrimary,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Menampilkan gambar
            _imageFile != null
                ? Image.memory(
                    _imageFile!,
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  )
                : Container(
                    color: Colors.grey,
                    height: 250,
                    width: double.infinity,
                  ),

            // Memberikan jarak
            const SizedBox(height: 20),

            // Tombol Take Picture
            ElevatedButton(
              onPressed: _showPicker,
              child: const Text('Take Picture'),
            ),
          ],
        ),
      ),
    );
  }
}
