// select_upload_screen.dart
import 'dart:io';
import 'package:firebase/storage/view/display_dowland_screen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';

class SelectUploadScreen extends StatefulWidget {
  const SelectUploadScreen({super.key});

  @override
  State<SelectUploadScreen> createState() => _SelectUploadScreenState();
}

class _SelectUploadScreenState extends State<SelectUploadScreen> {
  File? _pickedImage;
  bool _isUploading = false;
  final _picker = ImagePicker();

  // Galeriden resim seçme işlevi
  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _pickedImage = File(pickedFile.path);
      });
    }
  }

  // Firebase Storage'a yükleme işlevi
  Future<void> _uploadMascot() async {
    if (_pickedImage == null) return;

    setState(() {
      _isUploading = true;
    });

    try {
      // 1. Storage Referansı Oluşturma
      // Benzersiz bir dosya adı oluşturmak için zaman damgası kullanıyoruz
      String fileName =
          'mascots/${DateTime.now().millisecondsSinceEpoch}_mascot.jpg';
      Reference storageRef = FirebaseStorage.instance.ref().child(fileName);

      // 2. Dosyayı Yükleme
      UploadTask uploadTask = storageRef.putFile(_pickedImage!);

      // 3. Yüklemenin Tamamlanmasını ve URL'yi Alma
      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();

      // Başarılı Yükleme Mesajı
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Maskot başarıyla yüklendi!')),
        );

        // 4. İkinci Ekrana Yönlendirme (URL'yi Taşıyarak)
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => DisplayDownloadScreen(mascotUrl: downloadUrl),
          ),
        );
      }
    } on FirebaseException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Yükleme hatası: ${e.message}')));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isUploading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('1. Maskotu Seç ve Yükle'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Resim Seçme Butonu
              ElevatedButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.pets),
                label: const Text('Maskot Fotoğrafını Seç'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(15),
                  backgroundColor: Colors.lightGreen,
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 30),

              // Seçilen Resmi Göster
              if (_pickedImage != null)
                Column(
                  children: [
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(_pickedImage!, fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Yükleme Butonu (Resim seçildikten sonra görünür)
                    _isUploading
                        ? const CircularProgressIndicator()
                        : ElevatedButton.icon(
                          onPressed: _uploadMascot,
                          icon: const Icon(Icons.cloud_upload),
                          label: const Text('Maskotu Yükle'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 25,
                              vertical: 15,
                            ),
                            backgroundColor: Colors.green.shade700,
                            foregroundColor: Colors.white,
                          ),
                        ),
                  ],
                )
              else
                const Text(
                  'Lütfen takım maskotunuzun fotoğrafını seçin.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
