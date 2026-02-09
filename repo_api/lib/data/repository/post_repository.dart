import 'package:repo_api/data/model/post_model.dart';
import 'package:repo_api/data/sources/posts_api.dart';

class PostRepository {
  PostsApi api = PostsApi();

  Future<List<PostModel>> getPosts() async {

   List<PostModel> posts = await api.getPosts();
     return posts;
  }
}