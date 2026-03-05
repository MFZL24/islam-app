class Surah {
  final int number;
  final String nameShort;
  final String nameTransliteration;
  final String nameTranslation;
  final int numberOfVerses;
  final String revelation;
  final String tafsir;
  final List<Ayah> verses;

  Surah({
    required this.number,
    required this.nameShort,
    required this.nameTransliteration,
    required this.nameTranslation,
    required this.numberOfVerses,
    required this.revelation,
    required this.tafsir,
    required this.verses,
  });

  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      number: json['number'],
      nameShort: json['name']['short'],
      nameTransliteration: json['name']['transliteration']['id'],
      nameTranslation: json['name']['translation']['id'],
      numberOfVerses: json['numberOfVerses'],
      revelation: json['revelation']['id'],
      tafsir: json['tafsir']['id'],
      verses: json['verses'] != null
          ? (json['verses'] as List).map((i) => Ayah.fromJson(i)).toList()
          : [],
    );
  }
}

class Ayah {
  final int numberInQuran;
  final int numberInSurah;
  final String arabic;
  final String transliteration;
  final String translation;

  Ayah({
    required this.numberInQuran,
    required this.numberInSurah,
    required this.arabic,
    required this.transliteration,
    required this.translation,
  });

  factory Ayah.fromJson(Map<String, dynamic> json) {
    return Ayah(
      numberInQuran: json['number']['inQuran'],
      numberInSurah: json['number']['inSurah'],
      arabic: json['text']['arab'],
      transliteration: json['text']['transliteration']['en'],
      translation: json['translation']['id'],
    );
  }
}
