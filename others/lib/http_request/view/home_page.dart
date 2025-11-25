import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:others/http_request/model/user_model.dart';
import 'package:others/http_request/service/connect_user.dart';

class ConnectionScreen extends StatefulWidget {
  const ConnectionScreen({super.key});

  @override
  State<ConnectionScreen> createState() => _ConnectionScreenState();
}

class _ConnectionScreenState extends State<ConnectionScreen> {
  String API_URL = 'https://randomuser.me/api/?results=2';
  late Future<List<ConnectUser>> futureUsers;
  ConnectApi api = ConnectApi();

  @override
  void initState() {
    super.initState();
    futureUsers = api.fetchPost();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Neon Academy: Bağlantı Kuruldu'),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Center(
        child: FutureBuilder<List<ConnectUser>>(
          future: futureUsers,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              if (snapshot.data!.length >= 2) {
                return _buildConnectionView(
                  snapshot.data![0],
                  snapshot.data![1],
                );
              } else {
                return const Text('Beklenen kullanıcı sayısı (2) alınamadı.');
              }
            } else if (snapshot.hasError) {
              return Text(
                'Hata: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              );
            }

            return const CircularProgressIndicator(color: Colors.pink);
          },
        ),
      ),
    );
  }

  Widget _buildConnectionView(ConnectUser user1, ConnectUser user2) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text(
            'Barbie ve Ken Bağlandı!',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.pink,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildUserCard(user1, "Barbie"),
              const SizedBox(width: 16),
              _buildUserCard(user2, "Ken"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUserCard(ConnectUser user, String role) {
    return Expanded(
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                role,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: role == "Barbie" ? Colors.pink : Colors.blue,
                ),
              ),
              const SizedBox(height: 8),
              CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(user.pictureUrl),
              ),
              const SizedBox(height: 12),
              _buildDataRow(Icons.person, "İsim:", user.name),
              _buildDataRow(Icons.email, "E-posta:", user.email),
              _buildDataRow(Icons.location_on, "Konum:", user.location),
              _buildDataRow(
                Icons.calendar_today,
                "Kayıt Tarihi:",
                DateFormat('dd MMM yyyy').format(user.registrationDate),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDataRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: Colors.grey.shade600),
          const SizedBox(width: 8),
          Flexible(
            child: RichText(
              text: TextSpan(
                style: TextStyle(fontSize: 13, color: Colors.grey.shade800),
                children: [
                  TextSpan(
                    text: label,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: value),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
