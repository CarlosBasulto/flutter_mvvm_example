import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/post_service.dart';

class PostViewModel extends ChangeNotifier {
  final PostService _service = PostService();

  List<Post> posts = [];
  bool loading = false;

  Future<void> loadPosts() async {
    loading = true;
    notifyListeners();

    posts = await _service.fetchPosts();

    loading = false;
    notifyListeners();
  }
}