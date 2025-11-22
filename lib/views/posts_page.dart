import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/post_viewmodel.dart';

class PostsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PostViewModel>();

    return Scaffold(
      appBar: AppBar(title: Text("Posts (MVVM)")),
      body: vm.loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: vm.posts.length,
              itemBuilder: (context, index) {
                final post = vm.posts[index];
                return ListTile(
                  title: Text(post.title),
                  subtitle: Text(post.body),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => vm.loadPosts(),
        child: Icon(Icons.download),
      ),
    );
  }
}