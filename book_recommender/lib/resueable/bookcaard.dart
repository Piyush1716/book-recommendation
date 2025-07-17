import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:typed_data';

class CustomImageWithHeaders extends StatelessWidget {
  final String imageUrl;
  final double? height;
  final BoxFit? fit;

  const CustomImageWithHeaders({
    required this.imageUrl,
    this.height,
    this.fit,
    Key? key,
  }) : super(key: key);

  Future<Uint8List> _fetchImage(String url) async {
    final response = await http.get(
      Uri.parse(url),
      headers: {'User-Agent': 'Mozilla/5.0'},
    );

    if (response.statusCode == 200) {
      return response.bodyBytes;
    } else {
      throw Exception('Failed to load image');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List>(
      future: _fetchImage(imageUrl),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Container(
            height: height,
            color: Colors.grey[200],
            child: Center(child: CircularProgressIndicator()),
          );
        } else if (snapshot.hasError) {
          return Container(
            height: height,
            color: Colors.grey[300],
            child: Icon(Icons.error),
          );
        } else {
          return Image.memory(snapshot.data!, height: height, fit: fit);
        }
      },
    );
  }
}
