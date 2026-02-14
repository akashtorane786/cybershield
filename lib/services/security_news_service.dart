import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_article.dart';

class SecurityNewsService {
  static const String _apiKey = '6a5a917ae33c49d2bf19403f0d6919ab';

  static const String _baseUrl =
      'https://newsapi.org/v2/everything?q=cybersecurity&sortBy=publishedAt&language=en';

  Future<List<NewsArticle>> fetchSecurityNews({
    String selectedSource = 'all',
  }) async {
    final String url = selectedSource == 'all'
        ? '$_baseUrl&apiKey=$_apiKey'
        : '$_baseUrl&sources=$selectedSource&apiKey=$_apiKey';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articles = data['articles'];

      return articles
          .map((json) => NewsArticle.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load security news');
    }
  }
}
