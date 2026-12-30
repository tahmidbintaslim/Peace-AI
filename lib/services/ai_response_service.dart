import '../models/message.dart';
import '../models/islamic_content.dart';
import 'islamic_knowledge_service.dart';
import 'meaning_search.dart';

class AIResponseService {
  final IslamicKnowledgeService _knowledgeService = IslamicKnowledgeService();

  /// Search by meaning; null uses the built-in texts only.
  final MeaningSearch? meaningSearch;

  AIResponseService({this.meaningSearch});
  static int _replyCount = 0;

  // A message made only of these words is a greeting, not a question.
  static final Set<String> _greetings = IslamicKnowledgeService.wordsOf(
    'assalam assalamu asalamu salam salaam alaikum alaykum walaikum wa '
    'hello hi hey সালাম আসসালাম আসসালামু আলাইকুম ওয়ালাইকুম হ্যালো হাই',
  ).toSet();

  /// Builds the reply to [userQuery]. The text is only a short line about
  /// where the results come from; verses and hadith are carried as stored
  /// texts and shown word for word.
  Future<Message> generateResponse(
    String userQuery, {
    bool bangla = false,
  }) async {
    final query = userQuery.trim();
    String tr(String bn, String en) => bangla ? bn : en;

    final words = IslamicKnowledgeService.wordsOf(query);
    if (words.isNotEmpty && words.every(_greetings.contains)) {
      return _reply(tr(
        'ওয়ালাইকুম আসসালাম। যা জানতে চান লিখুন, কাছাকাছি আয়াত ও হাদিস সূত্রসহ দেখাব।',
        'Wa alaikum assalam. Type your question and I will show the closest '
            'verses and hadith, each with its reference.',
      ));
    }

    // Why the full search gave nothing, said before any offline result.
    String? problem;
    if (meaningSearch != null) {
      try {
        final matches = await meaningSearch!(query);
        if (matches.isNotEmpty) {
          return _reply(
            tr(
              'অর্থের দিক থেকে সবচেয়ে কাছাকাছি লেখা। এটি অনুসন্ধানের ফল, ফতোয়া নয়।',
              'The closest stored texts in meaning. These are search results, '
                  'not a ruling.',
            ),
            matches: matches,
          );
        }
      } on SearchFailure catch (failure) {
        problem = switch (failure) {
          SearchFailure.tooFast => tr(
              'অল্প সময়ে অনেক অনুসন্ধান হয়েছে। এক মিনিট পরে আবার চেষ্টা করুন।',
              'Too many searches in a short time. Try again in a minute.',
            ),
          SearchFailure.dailyLimit => tr(
              'আজকের অনুসন্ধানের সীমা শেষ। কাল আবার চেষ্টা করুন।',
              "Today's search limit is used up. Try again tomorrow.",
            ),
          SearchFailure.unavailable => tr(
              'পূর্ণ অনুসন্ধানে পৌঁছানো যায়নি। ইন্টারনেট সংযোগ দেখে আবার চেষ্টা করুন।',
              'The full search could not be reached. Check your connection '
                  'and try again.',
            ),
        };
      }
    }

    // Offline: the built-in texts that contain most of the question's words.
    final verses = _knowledgeService.rankQuran(query);
    final hadiths = _knowledgeService.rankHadith(query);
    int score(String text) => IslamicKnowledgeService.matchCount(query, text);
    final verseScore = verses.isEmpty
        ? 0
        : score(IslamicKnowledgeService.verseSearchText(verses.first));
    final hadithScore = hadiths.isEmpty
        ? 0
        : score(IslamicKnowledgeService.hadithSearchText(hadiths.first));
    final best = verseScore > hadithScore ? verseScore : hadithScore;
    if (best > 0) {
      return _reply(
        [
          if (problem != null) problem,
          tr(
            'আপাতত অ্যাপে রাখা অল্প কিছু লেখা থেকে শব্দ মিলিয়ে দেখানো হলো।',
            'Matched by words in the small set of texts kept in the app.',
          ),
        ].join(' '),
        references: [
          if (verseScore == best) verses.first.reference,
          if (hadithScore == best) hadiths.first.reference,
        ],
        retryQuery: problem == null ? null : query,
      );
    }

    return _reply(
      problem ??
          tr(
            'কাছাকাছি কোনো লেখা পাওয়া যায়নি। অন্যভাবে বা একটু বিস্তারিত লিখে দেখুন।',
            'No close text was found. Try other words or a fuller question.',
          ),
      retryQuery: problem == null ? null : query,
    );
  }

  Message _reply(
    String text, {
    List<String>? references,
    List<SearchMatch>? matches,
    String? retryQuery,
  }) {
    final now = DateTime.now();
    return Message(
      // The counter keeps ids unique when two replies share a timestamp.
      id: '${now.microsecondsSinceEpoch}-${_replyCount++}',
      text: text,
      isUser: false,
      timestamp: now,
      references: references,
      matches: matches,
      retryQuery: retryQuery,
    );
  }
}
