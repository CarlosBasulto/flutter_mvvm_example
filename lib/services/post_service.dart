import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class PostService {
  //final String baseUrl = "https://jsonplaceholder.typicode.com";
  final String baseUrl = "https://corsproxy.io/?https://jsonplaceholder.typicode.com";

  Future<List<Post>> fetchPosts() async {
    final response = await http.get(Uri.parse("$baseUrl/posts"));

    if (response.statusCode == 200) {
      List<dynamic> jsonData = jsonDecode(response.body);
      return jsonData.map((p) => Post.fromJson(p)).toList();
    } else {
      throw Exception("Error al obtener posts");
    }
  }
}