import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:repo_api/data/model/post_model.dart';
class PostsApi {
  String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<PostModel>> getPosts() async {
    try {
      final response = await  http.get(
        Uri.parse('$baseUrl/posts'),
        headers: {
        'accept' : 'application/json'
         }
        );
      final data = jsonDecode(response.body) as List;
      return data.map((e) => PostModel.fromJson(e)).toList();
    }catch(e) {
      print(e);
      return[];
    }
    
  }
}