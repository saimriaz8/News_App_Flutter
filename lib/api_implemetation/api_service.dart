import 'package:news_app_flutter/common/all_imports.dart';

extension ResponseModification on Response {
  bool get isSuccess => statusCode == 200 || statusCode == 201;
}

abstract class ApiService {
  static const String baseUrl = 'newsapi.org';
  String get apiUrl;
  String get apiKey => 'fbb6e399b37740519dda3944cbdaebbd';
  String get url => '$baseUrl$apiUrl';

  Future<dynamic> fetch({
    String? endPoint,
    Map<String, String>? queryParams,
  }) async {
    final uri = Uri.https(
      baseUrl,
      '/v2${endPoint ?? apiUrl}',
      {'apiKey': apiKey, ...?queryParams},
    );

    var response = await get(uri);
    if (response.isSuccess) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to fetch data: ${response.statusCode}');
    }
  }
}
