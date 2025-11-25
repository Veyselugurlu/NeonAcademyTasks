import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:others/http_request/model/user_model.dart';

class ConnectApi {
  final String API_URL = 'https://randomuser.me/api/?results=2';

  Future<List<ConnectUser>> fetchPost() async {
    final response = await http.get(Uri.parse(API_URL));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);

      final List<dynamic> results = jsonResponse['results'];

      List<ConnectUser> users =
          results
              .map((json) => ConnectUser.fromJson(json as Map<String, dynamic>))
              .toList();

      return users;
    } else {
      throw Exception('API\'den veri çekilemedi: ${response.statusCode}');
    }
  }
}
