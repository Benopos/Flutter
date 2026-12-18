import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cat_model.dart';

class NasaService {
  Future<List<CatImage>> fetchPhotos() async {
    final url = Uri.parse(
      'https://api.thecatapi.com/v1/images/search?limit=10',
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data
          .map((item) => CatImage.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Ошибка запроса: ${response.statusCode}');
    }
  }
}