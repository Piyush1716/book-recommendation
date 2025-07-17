import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:book_recommender/models/book_model.dart';

class ApiServices {
  final String baseUrl = 'http://192.168.43.72:5000/api';

  Future<List<Book>?> fetchPopularBooks() async {
    final url = Uri.parse('$baseUrl/popular-books');
    return _handleRequest(() async {
      final response = await http.get(url);
      return response;
    });
  }

  Future<List<Book>?> getRecommendations(String name) async {
    final url = Uri.parse('$baseUrl/recommend');
    return _handleRequest(() async {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'book_name': name}),
      );
      return response;
    });
  }

  Future<List<Book>?> _handleRequest(Future<http.Response> Function() request) async {
    try {
      final response = await request();
      if (response.statusCode == 200) {
        return Book.parseBooksFromJson(jsonDecode(response.body));
      } else {
        throw ApiException('Server error: ${response.statusCode}');
      }
    } on SocketException {
      throw ApiException('No internet connection. Please check your network.');
    } on FormatException {
      throw ApiException('Invalid response format from the server.');
    } catch (e) {
      throw ApiException('An unexpected error occurred: $e');
    }
  }
}

class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => message;
}
