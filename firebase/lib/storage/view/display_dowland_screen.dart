// display_download_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class DisplayDownloadScreen extends StatefulWidget {
  final String mascotUrl;

  const DisplayDownloadScreen({super.key, required this.mascotUrl});

  @override
  State<DisplayDownloadScreen> createState() => _DisplayDownloadScreenState();
}

class _DisplayDownloadScreenState extends State<DisplayDownloadScreen> {
  String? _downloadStatus;

  // Fotoğrafı İndirme İşlevi
  Future<void> _downloadMascot() async {
    setState(() {
      _downloadStatus = 'İndiriliyor...';
    });

    try {
      // 1. İzin Kontrolü (Depolama İzni)
      // iOS: İndirilen dosyalar uygulama dizininde saklandığı için izin genellikle gerekmez.
      // Android: Dosyayı genel galeriye kaydetmek için izin gerekir.
      if (Platform.isAndroid) {
        var status = await Permission.storage.request();
        if (!status.isGranted) {
          setState(() {
            _downloadStatus = 'İndirme izni reddedildi.';
          });
          return;
        }
      }

      // 2. HTTP İsteği ile Veriyi Çekme
      final response = await http.get(Uri.parse(widget.mascotUrl));
      if (response.statusCode != 200) {
        throw Exception('Resim indirilemedi: ${response.statusCode}');
      }

      // 3. Dosyanın Kaydedileceği Yolu Belirleme
      final directory =
          Platform.isAndroid
              ? await getExternalStorageDirectory() // Android
              : await getApplicationDocumentsDirectory(); // iOS/Diğer

      // Benzersiz dosya adı oluşturma
      final filePath =
          '${directory!.path}/mascot_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final file = File(filePath);

      // 4. Veriyi Dosyaya Yazma
      await file.writeAsBytes(response.bodyBytes);

      setState(() {
        _downloadStatus = 'Başarıyla indirildi ve kaydedildi:\n$filePath';
      });
    } catch (e) {
      setState(() {
        _downloadStatus = 'İndirme işleminde hata oluştu: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('2. Maskot URL ve İndir'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Yüklenen Maskotun URL Adresi:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 8),

            // Maskotun URL'si
            SelectableText(
              widget.mascotUrl,
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const Divider(height: 30),

            const Text(
              'Yüklenen Maskot Önizlemesi:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            // Maskotun Önizlemesi
            Center(
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blueAccent, width: 3),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 2,
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    widget.mascotUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value:
                              loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                  : null,
                        ),
                      );
                    },
                    errorBuilder:
                        (context, error, stackTrace) => const Center(
                          child: Text('Resim yüklenirken hata oluştu.'),
                        ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // İndirme Butonu
            Center(
              child: ElevatedButton.icon(
                onPressed:
                    _downloadStatus == 'İndiriliyor...'
                        ? null
                        : _downloadMascot,
                icon: const Icon(Icons.file_download),
                label: Text(
                  _downloadStatus == 'İndiriliyor...'
                      ? 'İndiriliyor...'
                      : 'Maskot Fotoğrafını İndir',
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  backgroundColor: Colors.blue.shade700,
                  foregroundColor: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // İndirme Durumu
            if (_downloadStatus != null)
              Center(
                child: Text(
                  _downloadStatus!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color:
                        _downloadStatus!.startsWith('Başarıyla')
                            ? Colors.green
                            : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
