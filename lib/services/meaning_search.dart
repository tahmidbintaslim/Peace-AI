import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/islamic_content.dart';

/// Asks peace-api for the stored verses and hadith closest in meaning
/// to a question, best first. Throws [SearchFailure] when it gets no answer.
typedef MeaningSearch = Future<List<SearchMatch>> Function(String query);

enum SearchFailure implements Exception { unavailable, tooFast, dailyLimit }

// Called directly, not through /api/search: the rate limit is per address, and
// behind the proxy every reader would share one. The region is the database's.
final Uri _endpoint =
    Uri.parse('https://nbsbfhtsnitkchclxlwx.supabase.co/functions/v1/peace-api'
        '?forceFunctionRegion=ap-northeast-2');

/// How many texts one reply shows.
const int meaningSearchLimit = 3;

/// The longest question the API accepts.
const int maxQueryLength = 500;

Future<List<SearchMatch>> searchByMeaning(String query) async {
  try {
    final res = await http
        .post(_endpoint,
            headers: {'content-type': 'application/json'},
            body: jsonEncode({'query': query, 'limit': meaningSearchLimit}))
        .timeout(const Duration(seconds: 20));
    final body = jsonDecode(utf8.decode(res.bodyBytes));
    if (res.statusCode == 429) {
      throw body['error'] == 'daily_limit'
          ? SearchFailure.dailyLimit
          : SearchFailure.tooFast;
    }
    if (res.statusCode != 200) throw SearchFailure.unavailable;
    return [
      for (final m in body['matches'] as List)
        SearchMatch.fromJson(m as Map<String, dynamic>),
    ];
  } on SearchFailure {
    rethrow;
  } catch (_) {
    throw SearchFailure.unavailable;
  }
}
