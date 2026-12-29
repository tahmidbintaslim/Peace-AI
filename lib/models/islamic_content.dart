class QuranVerse {
  final int surah;
  final int verse;
  final String arabicText;
  final String translation;
  final String surahName;
  final String bengali;
  final String surahNameBengali;

  QuranVerse({
    required this.surah,
    required this.verse,
    required this.arabicText,
    required this.translation,
    required this.surahName,
    this.bengali = '',
    this.surahNameBengali = '',
  });

  String get reference => '$surahName $surah:$verse';

  SearchMatch get asMatch => SearchMatch(
        kind: 'quran',
        reference: reference,
        referenceBengali:
            surahNameBengali.isEmpty ? null : '$surahNameBengali $surah:$verse',
        url: 'https://quran.com/$surah/$verse',
        arabic: arabicText,
        english: translation,
        bengali: bengali,
      );
}

class Hadith {
  final String collection;
  final String bookNumber;
  final String hadithNumber;
  final String arabicText;
  final String translation;
  final String narrator;

  Hadith({
    required this.collection,
    required this.bookNumber,
    required this.hadithNumber,
    required this.arabicText,
    required this.translation,
    required this.narrator,
  });

  /// sunnah.com numbering ("Sahih Muslim 2553a") when [bookNumber] is empty;
  /// the older book:hadith form otherwise.
  String get reference => bookNumber.isEmpty
      ? '$collection $hadithNumber'
      : '$collection $bookNumber:$hadithNumber';

  SearchMatch get asMatch => SearchMatch(
        kind: 'hadith',
        reference: reference,
        english: translation,
        narrator: narrator,
      );
}

/// A stored text returned by the search API (peace-api), shown word for
/// word with its reference. Any text field can be null when the source has
/// no such translation; [grade] is null when the source gives no grade.
class SearchMatch {
  final String kind; // "quran" or "hadith"
  final String reference;
  final String? referenceBengali;
  final String? url;
  final String? arabic;
  final String? english;
  final String? bengali;
  final String? grade;
  final String? narrator; // built-in hadith only; the API has it in the text

  const SearchMatch({
    required this.kind,
    required this.reference,
    this.referenceBengali,
    this.url,
    this.arabic,
    this.english,
    this.bengali,
    this.grade,
    this.narrator,
  });

  bool get isHadith => kind == 'hadith';
  bool get isQuran => kind == 'quran';

  factory SearchMatch.fromJson(Map<String, dynamic> json) => SearchMatch(
        kind: json['kind'] as String,
        reference: json['reference'] as String,
        referenceBengali: json['referenceBengali'] as String?,
        url: json['url'] as String?,
        arabic: json['arabic'] as String?,
        english: json['english'] as String?,
        bengali: json['bengali'] as String?,
        grade: json['grade'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'kind': kind,
        'reference': reference,
        'referenceBengali': referenceBengali,
        'url': url,
        'arabic': arabic,
        'english': english,
        'bengali': bengali,
        'grade': grade,
      };
}
