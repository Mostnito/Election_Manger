// lib/api_service.dart
import 'dart:convert';

import 'package:http/http.dart' as http;

Future<List<String>> fetchPosts() async {
  final response = await http.get(
    Uri.parse('https://raw.githubusercontent.com/kongvut/thai-province-data/refs/heads/master/data/raw/provinces.json'),
    headers: {
      'User-Agent':
          'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Safari/537.36',
      'Accept': 'application/json',
    },
  );

  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
     final List<String> provinceNames = data.map((item) => item['name_th'].toString()).toList();
    return provinceNames;
  } else {
    throw Exception('Failed to load province');
  }
}