import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:getapi/posts_model_class.dart';
import 'package:http/http.dart' as http;

final postProvider = FutureProvider<List<PostsModelClass>>((ref) async {
  final response = await http.get(
    Uri.parse("https://jsonplaceholder.typicode.com/posts"),
  );

  if (response.statusCode == 200) {
    final List data = jsonDecode(response.body);

    return data.map((item) => PostsModelClass.fromMap(item)).toList();
  } else {
    throw "Something went wrong";
  }
});
