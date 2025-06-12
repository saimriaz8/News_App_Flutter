import 'package:news_app_flutter/api_implemetation/api_service.dart';
import 'package:news_app_flutter/model_classes/news.dart';

class HeadlineApiSevice extends ApiService {
  @override
  String get apiUrl => '/top-headlines';

  Future<List<Article>> fetchTopHeadlines({String? category}) async {
    final data =
        category == null
            ? await fetch(
              queryParams: {
                'country': 'us', // Optional: You can add more query params here
              },
            )
            : await fetch(
              queryParams: {
                'category':
                    category, // Optional: You can add more query params here
              },
            );

    // Ensure that 'articles' key exists and is a list
    if (data is Map<String, dynamic> && data.containsKey('articles')) {
      return (data['articles'] as List)
          .map((map) => Article.fromMap(map))
          .toList();
    } else {
      throw Exception('Invalid response format');
    }
  }

  Future<List<Article>> fetchTopHeadlinesWithQuery({
    String? category,
    required String q,
  }) async {
    if (q.trim().isEmpty) {
      throw Exception('Search query cannot be empty');
    }

    final queryParams = {
      'q': q,
      'country': 'us', // Required if using category
      if (category != null) 'category': category,
    };

    final data = await fetch(queryParams: queryParams);

    if (data is Map<String, dynamic> && data.containsKey('articles')) {
      return (data['articles'] as List)
          .map((map) => Article.fromMap(map))
          .toList();
    } else {
      throw Exception('Invalid response format');
    }
  }
}
