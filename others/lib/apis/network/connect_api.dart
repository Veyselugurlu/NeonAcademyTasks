import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:others/apis/model/todo_model.dart';

class ConnectApi {
  Future<Post> fetchPost() async {
    final response = await http.get(Uri.parse(API_URL));

    if (response.statusCode == 200) {
      return Post.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('API\'den veri çekilemedi: ${response.statusCode}');
    }
  }

  String API_URL = 'https://jsonplaceholder.typicode.com/todos/1';
}
