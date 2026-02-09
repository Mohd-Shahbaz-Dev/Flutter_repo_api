import 'package:flutter/material.dart';
import 'package:repo_api/data/model/post_model.dart';
import 'package:repo_api/data/repository/post_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PostRepository repo = PostRepository();
 
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<PostModel>> (
        future: repo.getPosts(),
        builder: (context,snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasData && snapshot.data != null) {
            List<PostModel> posts = snapshot.data!;
            return ListView(
              children: [
                for (PostModel post in posts)
                ListTile(
                  title: Text(post.title),
                  subtitle: Text(post.body),
                )
              ],
            );
          }
          return SizedBox();
        },
      )
        
    );
  }
}