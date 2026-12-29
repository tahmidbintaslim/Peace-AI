import '../data/quran_verses.dart';
import '../models/islamic_content.dart';

class IslamicKnowledgeService {
  // Built-in texts for offline use. They have not been reviewed by a scholar.
  final List<QuranVerse> _quranVerses = builtInVerses;

  // Sample Hadiths - In production, this would come from a database or API
  final List<Hadith> _hadiths = [
    // Faith and Intentions
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '1',
      arabicText: 'إِنَّمَا الْأَعْمَالُ بِالنِّيَّاتِ',
      translation:
          'Verily, actions are by intentions, and every person will have what they intended.',
      narrator: 'Umar bin Al-Khattab',
    ),

    // Islamic Brotherhood
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '10',
      arabicText:
          'الْمُسْلِمُ مَنْ سَلِمَ الْمُسْلِمُونَ مِنْ لِسَانِهِ وَيَدِهِ',
      translation:
          'The Muslim is the one from whose tongue and hand the Muslims are safe.',
      narrator: 'Abdullah bin Amr',
    ),
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '13',
      arabicText:
          'لَا يُؤْمِنُ أَحَدُكُمْ حَتَّى يُحِبَّ لِأَخِيهِ مَا يُحِبُّ لِنَفْسِهِ',
      translation:
          'None of you truly believes until he loves for his brother what he loves for himself.',
      narrator: 'Anas bin Malik',
    ),

    // Mercy and Compassion
    Hadith(
      collection: 'Al-Adab Al-Mufrad',
      bookNumber: '',
      hadithNumber: '380',
      arabicText: 'ارْحَمُوا تُرْحَمُوا',
      translation:
          'Show mercy to others and you will receive mercy. Forgive others and Allah will forgive you.',
      narrator: 'Abdullah bin Amr',
    ),
    Hadith(
      collection: 'Sunan At-Tirmidhi',
      bookNumber: '',
      hadithNumber: '1924',
      arabicText: 'الرَّاحِمُونَ يَرْحَمُهُمُ الرَّحْمَنُ',
      translation:
          'The merciful will be shown mercy by the Most Merciful. Be merciful to those on earth and He who is in the heavens will have mercy upon you.',
      narrator: 'Abdullah bin Amr',
    ),

    // Knowledge and Learning
    Hadith(
      collection: 'Sahih Muslim',
      bookNumber: '',
      hadithNumber: '2699a',
      arabicText:
          'مَنْ سَلَكَ طَرِيقًا يَلْتَمِسُ فِيهِ عِلْمًا سَهَّلَ اللَّهُ لَهُ بِهِ طَرِيقًا إِلَى الْجَنَّةِ',
      translation:
          'Whoever travels a path in search of knowledge, Allah will make easy for him a path to Paradise.',
      narrator: 'Abu Hurairah',
    ),

    // Good Character
    Hadith(
      collection: 'Sunan At-Tirmidhi',
      bookNumber: '',
      hadithNumber: '2018',
      arabicText:
          'إِنَّ مِنْ أَحَبِّكُمْ إِلَيَّ وَأَقْرَبِكُمْ مِنِّي مَجْلِسًا يَوْمَ الْقِيَامَةِ أَحَاسِنَكُمْ أَخْلَاقًا',
      translation:
          'The most beloved of you to me and the nearest to me in the Hereafter are those with the best character.',
      narrator: 'Jabir bin Abdullah',
    ),
    Hadith(
      collection: 'Sahih Muslim',
      bookNumber: '',
      hadithNumber: '2553a',
      arabicText: 'الْبِرُّ حُسْنُ الْخُلُقِ',
      translation: 'Righteousness is good character.',
      narrator: 'An-Nawwas bin Sam\'an',
    ),

    // Prayer
    Hadith(
      collection: 'Sahih Muslim',
      bookNumber: '',
      hadithNumber: '223',
      arabicText: 'الصَّلَاةُ نُورٌ',
      translation: 'Prayer is light.',
      narrator: 'Abu Malik Al-Ash\'ari',
    ),
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '528',
      arabicText:
          'أَرْأَيْتُمْ لَوْ أَنَّ نَهْرًا بِبَابِ أَحَدِكُمْ يَغْتَسِلُ فِيهِ كُلَّ يَوْمٍ خَمْسًا',
      translation:
          'If there was a river at the door of any one of you and he bathed in it five times a day, would any dirt remain on him? That is the example of the five prayers with which Allah wipes out sins.',
      narrator: 'Abu Hurairah',
    ),

    // Patience and Gratitude
    Hadith(
      collection: 'Sahih Muslim',
      bookNumber: '',
      hadithNumber: '2999',
      arabicText: 'عَجَبًا لِأَمْرِ الْمُؤْمِنِ إِنَّ أَمْرَهُ كُلَّهُ خَيْرٌ',
      translation:
          'How wonderful is the affair of the believer, for all his affairs are good. If something good happens to him, he is grateful, and if something bad happens, he is patient.',
      narrator: 'Suhaib',
    ),

    // Charity and Kindness
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '6021',
      arabicText: 'كُلُّ مَعْرُوفٍ صَدَقَةٌ',
      translation: 'Every good deed is charity.',
      narrator: 'Jabir bin Abdullah',
    ),
    Hadith(
      collection: 'Sunan At-Tirmidhi',
      bookNumber: '',
      hadithNumber: '1956',
      arabicText: 'تَبَسُّمُكَ فِي وَجْهِ أَخِيكَ صَدَقَةٌ',
      translation: 'Your smile in the face of your brother is charity.',
      narrator: 'Abu Dharr',
    ),

    // Justice and Honesty
    Hadith(
      collection: 'Sahih Muslim',
      bookNumber: '',
      hadithNumber: '2607a',
      arabicText:
          'عَلَيْكُمْ بِالصِّدْقِ فَإِنَّ الصِّدْقَ يَهْدِي إِلَى الْبِرِّ',
      translation:
          'Be truthful, for truthfulness leads to righteousness, and righteousness leads to Paradise.',
      narrator: 'Abdullah bin Mas\'ud',
    ),

    // Family and Parents
    Hadith(
      collection: 'Sunan At-Tirmidhi',
      bookNumber: '',
      hadithNumber: '1899',
      arabicText: 'رِضَا الرَّبِّ فِي رِضَا الْوَالِدِ',
      translation:
          'The pleasure of the Lord is in the pleasure of the parent, and the displeasure of the Lord is in the displeasure of the parent.',
      narrator: 'Abdullah bin Amr',
    ),

    // Unity and Cooperation
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '6026',
      arabicText:
          'الْمُؤْمِنُ لِلْمُؤْمِنِ كَالْبُنْيَانِ يَشُدُّ بَعْضُهُ بَعْضًا',
      translation:
          'The believer to another believer is like a building whose different parts enforce each other.',
      narrator: 'Abu Musa',
    ),

    // Remembrance of Allah
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '6406',
      arabicText:
          'كَلِمَتَانِ خَفِيفَتَانِ عَلَى اللِّسَانِ ثَقِيلَتَانِ فِي الْمِيزَانِ',
      translation:
          'There are two words which are light on the tongue, heavy on the scales: SubhanAllah wa bihamdihi, SubhanAllah al-Azim (Glory be to Allah and praise Him, Glory be to Allah the Almighty).',
      narrator: 'Abu Hurairah',
    ),

    // Avoiding Sin
    Hadith(
      collection: 'Sahih Muslim',
      bookNumber: '',
      hadithNumber: '2563a',
      arabicText: 'إِيَّاكُمْ وَالظَّنَّ فَإِنَّ الظَّنَّ أَكْذَبُ الْحَدِيثِ',
      translation:
          'Beware of suspicion, for suspicion is the worst of false tales.',
      narrator: 'Abu Hurairah',
    ),

    // Hope and Fear
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '6485',
      arabicText:
          'لَوْ تَعْلَمُونَ مَا أَعْلَمُ لَضَحِكْتُمْ قَلِيلًا وَلَبَكَيْتُمْ كَثِيرًا',
      translation:
          'If you knew what I know, you would laugh little and weep much.',
      narrator: 'Abu Hurairah',
    ),
  ];

  QuranVerse? getRandomVerse() {
    if (_quranVerses.isEmpty) return null;
    return _quranVerses[
        DateTime.now().millisecondsSinceEpoch % _quranVerses.length];
  }

  Hadith? getRandomHadith() {
    if (_hadiths.isEmpty) return null;
    return _hadiths[DateTime.now().millisecondsSinceEpoch % _hadiths.length];
  }

  // Get all Quran verses
  List<QuranVerse> getAllVerses() {
    return List.unmodifiable(_quranVerses);
  }

  // Get all Hadiths
  List<Hadith> getAllHadiths() {
    return List.unmodifiable(_hadiths);
  }

  // Get verse by surah and verse number
  QuranVerse? getVerse(int surah, int verse) {
    try {
      return _quranVerses.firstWhere(
        (v) => v.surah == surah && v.verse == verse,
      );
    } catch (e) {
      return null;
    }
  }

  // Get verses by surah name
  List<QuranVerse> getVersesBySurah(String surahName) {
    return _quranVerses
        .where(
            (verse) => verse.surahName.toLowerCase() == surahName.toLowerCase())
        .toList();
  }

  // Words that say nothing about the subject of a question.
  static const Set<String> _stopWords = {
    'a',
    'about',
    'am',
    'an',
    'and',
    'any',
    'are',
    'as',
    'at',
    'be',
    'by',
    'can',
    'could',
    'did',
    'do',
    'doe',
    'for',
    'from',
    'has',
    'have',
    'how',
    'i',
    'if',
    'in',
    'into',
    'is',
    'islam',
    'it',
    'me',
    'my',
    'of',
    'on',
    'or',
    'our',
    'please',
    'quran',
    'hadith',
    'say',
    'should',
    'show',
    'so',
    'some',
    'tell',
    'than',
    'that',
    'the',
    'their',
    'them',
    'there',
    'these',
    'thi',
    'to',
    'us',
    'verse',
    'was',
    'we',
    'what',
    'when',
    'where',
    'which',
    'who',
    'why',
    'will',
    'with',
    'would',
    'you',
    'your',
    'আমার',
    'আমি',
    'এর',
    'ও',
    'কি',
    'কী',
    'কে',
    'কেন',
    'কীভাবে',
    'কোন',
    'কোরআন',
    'কুরআন',
    'জন্য',
    'নিয়ে',
    'বলে',
    'বলেছে',
    'সম্পর্কে',
    'হাদিস',
    'হাদিসে',
  };

  /// Lowercased whole words of [text].
  // shortcut: a trailing "s" is dropped so "parents" matches "parent"; this
  // is not real stemming, and Bangla words match only in the same form. It is
  // the offline fallback; search by meaning handles the rest.
  static List<String> wordsOf(String text) {
    return RegExp('[a-z]+|[\u0980-\u09ff]+')
        .allMatches(text.toLowerCase())
        .map((m) => m[0]!)
        .map((w) =>
            w.length > 3 && w.endsWith('s') ? w.substring(0, w.length - 1) : w)
        .toList();
  }

  /// The words of [query] worth searching for, without stop words.
  static Set<String> significantWords(String query) {
    return wordsOf(query)
        .where((w) => w.length > 1 && !_stopWords.contains(w))
        .toSet();
  }

  /// How many of the significant words of [query] occur in [text].
  static int matchCount(String query, String text) {
    return significantWords(query).intersection(wordsOf(text).toSet()).length;
  }

  // Items matching at least one word, most matching words first. Ties keep
  // the dataset order.
  List<T> _rank<T>(List<T> items, String query, String Function(T) text) {
    final scores = {for (final i in items) i: matchCount(query, text(i))};
    final found = items.where((i) => scores[i]! > 0).toList();
    final order = {for (var i = 0; i < found.length; i++) found[i]: i};
    found.sort((a, b) {
      final byScore = scores[b]!.compareTo(scores[a]!);
      return byScore != 0 ? byScore : order[a]!.compareTo(order[b]!);
    });
    return found;
  }

  /// Verses whose translation or surah name contains words of [query].
  List<QuranVerse> rankQuran(String query) {
    return _rank(_quranVerses, query, verseSearchText);
  }

  /// Hadiths whose translation or narrator contains words of [query].
  List<Hadith> rankHadith(String query) {
    return _rank(_hadiths, query, hadithSearchText);
  }

  static String verseSearchText(QuranVerse v) =>
      '${v.translation} ${v.surahName} ${v.bengali}';

  static String hadithSearchText(Hadith h) => '${h.translation} ${h.narrator}';

  /// The verse or hadith a reference string points to, or null.
  ///
  /// Verse references saved by version 1.0 spell some surah names
  /// differently; those still open.
  Object? findByReference(String reference) {
    final space = reference.lastIndexOf(' ');
    final oldSurah =
        space < 0 ? null : oldSurahNames[reference.substring(0, space)];
    for (final verse in _quranVerses) {
      if (verse.reference == reference ||
          (oldSurah == verse.surah &&
              reference.endsWith(' ${verse.surah}:${verse.verse}'))) {
        return verse;
      }
    }
    for (final hadith in _hadiths) {
      if (hadith.reference == reference) return hadith;
    }
    return null;
  }

  /// The text a reference points to, ready to show; only the reference when
  /// it is not in the dataset.
  SearchMatch matchFor(String reference) {
    return switch (findByReference(reference)) {
      final QuranVerse verse => verse.asMatch,
      final Hadith hadith => hadith.asMatch,
      _ => SearchMatch(kind: '', reference: reference),
    };
  }

  /// Hadith collection names with the number of hadiths from each.
  Map<String, int> get hadithCollections {
    final counts = <String, int>{};
    for (final hadith in _hadiths) {
      counts[hadith.collection] = (counts[hadith.collection] ?? 0) + 1;
    }
    return counts;
  }

  // Get statistics
  int get totalVerses => _quranVerses.length;
  int get totalHadiths => _hadiths.length;

  // Get unique surah names
  List<String> getSurahNames() {
    final names = <String>{};
    for (var verse in _quranVerses) {
      names.add(verse.surahName);
    }
    return names.toList()..sort();
  }
}
