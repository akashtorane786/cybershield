import 'package:flutter/material.dart';
import '../services/security_news_service.dart';
import '../models/news_article.dart';

class SecurityNewsScreen extends StatefulWidget {
  const SecurityNewsScreen({super.key});

  @override
  State<SecurityNewsScreen> createState() => _SecurityNewsScreenState();
}

class _SecurityNewsScreenState extends State<SecurityNewsScreen> {
  final SecurityNewsService newsService = SecurityNewsService();

  String selectedSource = 'all';

  final Map<String, String> sources = {
    'All': 'all',
    'BBC News': 'bbc-news',
    'Times of India': 'the-times-of-india',
    'CNN': 'cnn',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Security News'),
        actions: [
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedSource,
              icon: const Icon(Icons.filter_list, color: Colors.white),
              items: sources.entries.map((entry) {
                return DropdownMenuItem<String>(
                  value: entry.value,
                  child: Text(entry.key),
                );
              }).toList(),
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  selectedSource = value;
                });
              },
            ),
          ),
        ],
      ),
      body: FutureBuilder<List<NewsArticle>>(
        future: newsService.fetchSecurityNews(
          selectedSource: selectedSource,
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Failed to load security news'),
            );
          }

          final newsList = snapshot.data ?? [];

          if (newsList.isEmpty) {
            return const Center(
              child: Text('No security news available'),
            );
          }

          return ListView.builder(
            itemCount: newsList.length,
            itemBuilder: (context, index) {
              final article = newsList[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        article.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(article.description),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
