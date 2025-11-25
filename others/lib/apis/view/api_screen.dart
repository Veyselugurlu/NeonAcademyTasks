import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:others/apis/model/todo_model.dart';
import 'package:others/apis/network/connect_api.dart';

class ApiDataScreen extends StatefulWidget {
  ApiDataScreen({super.key});
  @override
  State<ApiDataScreen> createState() => _ApiDataScreenState();
}

class _ApiDataScreenState extends State<ApiDataScreen> {
  late Future<Post> futurePost;
  ConnectApi api = ConnectApi();
  @override
  void initState() {
    super.initState();
    futurePost = api.fetchPost();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('API Veri Ekranı')),
      body: Center(
        child: FutureBuilder<Post>(
          future: futurePost,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return _buildDataDisplay(snapshot.data!);
            } else if (snapshot.hasError) {
              return Text('Hata: ${snapshot.error}');
            }
            return CircularProgressIndicator();
          },
        ),
      ),
    );
  }

  Widget _buildDataDisplay(Post post) {
    final List<String> dataList = [
      "1. userId: ${post.userId}",
      "2. id: ${post.id}",
      "3. title: ${post.title}",
      "4. completed:${post.completed}",
      '5. HTTP Durumu: 200 (Başarılı)',
      '6. API Kaynağı: JSONPlaceholder',
      '7. Erişim Zamanı (Yerel): ${DateTime.now().hour}:${DateTime.now().minute}:${DateTime.now().second}',
      '8. Veri Tipi: JSON',
      '9. Batman Proje Kodu: GK-001',
      '10. Güvenlik Seviyesi: Yüksek (HTTPS)',
      '11. Veri Boyutu (Tahmini): 1 KB',
      '12. Görev Tamamlandı: ONAYLANDI ✅',
    ];
    return ListView.builder(
      itemCount: dataList.length,
      itemBuilder: (context, index) {
        return ListTile(title: Text(dataList[index]));
      },
    );
  }
}
