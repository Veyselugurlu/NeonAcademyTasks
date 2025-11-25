import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:permission_handler/permission_handler.dart'; // Eğer permission_handler kullanmak isterseniz

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Yükleniyor durumunu yönetmek için
  bool _isUploading = false;

  Future<void> _pickAndUploadImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _isUploading = true;
      });
      File imageFile = File(pickedFile.path);
      await _uploadFile(imageFile);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Resim seçilmedi.')));
    }
  }

  // 2. Firebase Storage'a Yükleme ve Firestore'a Kaydetme
  Future<void> _uploadFile(File file) async {
    try {
      // Storage referansı oluşturma
      String fileName =
          'images/${DateTime.now().millisecondsSinceEpoch}_${file.path.split('/').last}';
      Reference storageRef = FirebaseStorage.instance.ref().child(fileName);

      // Dosyayı yükleme
      UploadTask uploadTask = storageRef.putFile(file);

      // Yüklemenin tamamlanmasını bekleme ve URL'yi alma
      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();

      // Firestore'a linki ve zaman damgasını kaydetme
      await FirebaseFirestore.instance.collection('photos').add({
        'url': downloadUrl,
        'timestamp': FieldValue.serverTimestamp(), // Kayıt zamanı
        // 'userId': FirebaseAuth.instance.currentUser?.uid, // Eğer kullanıcı ID'sini kaydetmek isterseniz
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Resim başarıyla yüklendi ve kaydedildi!'),
        ),
      );
    } on FirebaseException catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Yükleme hatası: ${e.message}')));
    } finally {
      setState(() {
        _isUploading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fotoğraf Koleksiyonu'),
        centerTitle: true,
      ),
      // 3. Resimleri Listeleme (StreamBuilder ile)
      body: StreamBuilder<QuerySnapshot>(
        stream:
            FirebaseFirestore.instance
                .collection('photos')
                .orderBy('timestamp', descending: true)
                .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Bir hata oluştu: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Henüz hiç fotoğraf yüklenmedi.'));
          }

          // Veri listesi
          final loadedDocs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: loadedDocs.length,
            itemBuilder: (context, index) {
              final data = loadedDocs[index].data() as Map<String, dynamic>;
              final imageUrl = data['url'];
              final timestamp = data['timestamp'] as Timestamp?;

              return Card(
                margin: const EdgeInsets.symmetric(
                  vertical: 8.0,
                  horizontal: 16.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Resmin gösterildiği yer
                    imageUrl != null
                        ? Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Center(
                              child: Padding(
                                padding: const EdgeInsets.all(32.0),
                                child: CircularProgressIndicator(
                                  value:
                                      loadingProgress.expectedTotalBytes != null
                                          ? loadingProgress
                                                  .cumulativeBytesLoaded /
                                              loadingProgress
                                                  .expectedTotalBytes!
                                          : null,
                                ),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(
                              child: Text('Resim yüklenemedi.'),
                            );
                          },
                        )
                        : const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text('Resim URL\'si yok.'),
                        ),
                    // Zaman bilgisini gösterme
                    if (timestamp != null)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Yükleme Tarihi: ${timestamp.toDate().toString().split(' ')[0]}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: _isUploading ? null : _pickAndUploadImage,
        tooltip: 'Fotoğraf Yükle',
        backgroundColor:
            _isUploading ? Colors.grey : Theme.of(context).primaryColor,
        child:
            _isUploading
                ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                : const Icon(Icons.add_a_photo),
      ),
    );
  }
}
