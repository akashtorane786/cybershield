import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsService {
  static const String _apiKey = '6a5a917ae33c49d2bf19403f0d6919ab';
  static const String _baseUrl = 'https://newsapi.org/v2/top-headlines';

  Future<List<NewsArticle>> fetchNews({String? source}) async {
    String url = '$_baseUrl?country=in&apiKey=$_apiKey';

    if (source != null && source.isNotEmpty) {
      url = '$_baseUrl?sources=$source&apiKey=$_apiKey';
    }

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articles = data['articles'];

      return articles
          .map((article) => NewsArticle.fromJson(article))
          .toList();
    } else {
      throw Exception('Failed to load news');
    }
  }
}
