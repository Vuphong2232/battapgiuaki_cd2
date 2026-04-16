import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/news_model.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  static Future<List<NewsModel>> fetchNews() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => NewsModel.fromJson(item)).toList();
      } else {
        throw Exception('API trả về lỗi: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Không thể kết nối tới máy chủ');
    }
  }
}