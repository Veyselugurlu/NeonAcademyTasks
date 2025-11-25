import 'package:flutter/material.dart';
import 'package:others/dio/model/singer.dart';
import 'package:others/dio/service/dio_service.dart';

class MusicListScreen extends StatefulWidget {
  const MusicListScreen({super.key});

  @override
  State<MusicListScreen> createState() => _MusicListScreenState();
}

class _MusicListScreenState extends State<MusicListScreen> {
  late Future<List<Singer>> futureSingers;
  final DioService dioService = DioService();

  @override
  void initState() {
    super.initState();
    futureSingers = dioService.fetchSingers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MelodyMaker: Top 5 Şarkıcı'),
        backgroundColor: Colors.red.shade700,
        centerTitle: true,
      ),
      body: FutureBuilder<List<Singer>>(
        future: futureSingers,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Veri çekilemedi: ${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                ),
              ),
            );
          } else if (snapshot.hasData) {
            return _buildSingerList(snapshot.data!);
          }
          return const Center(child: Text("Veri Yok."));
        },
      ),
    );
  }

  Widget _buildSingerList(List<Singer> singers) {
    return ListView.builder(
      itemCount: singers.length,
      itemBuilder: (context, index) {
        final singer = singers[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          elevation: 3,
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(singer.profilePicture),
            ),
            title: Text(
              singer.stageName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('${singer.genre} - ${singer.location}'),
            trailing: const Icon(Icons.play_circle_fill, color: Colors.red),
            onTap: () {
              print('${singer.stageName} çalmaya başladı!');
            },
          ),
        );
      },
    );
  }
}
