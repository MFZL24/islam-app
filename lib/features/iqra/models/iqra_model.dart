class IqraLesson {
  final int level;
  final String title;
  final String description;
  final List<IqraStep> steps;

  IqraLesson({
    required this.level,
    required this.title,
    required this.description,
    required this.steps,
  });
}

class IqraStep {
  final String arabic;
  final String latin;
  final String? instruction;

  IqraStep({
    required this.arabic,
    required this.latin,
    this.instruction,
  });
}

final List<IqraLesson> iqraData = [
  IqraLesson(
    level: 1,
    title: 'IQRA 1',
    description: 'Pengenalan Huruf Tunggal ber-Fathah',
    steps: [
      IqraStep(arabic: 'ا', latin: 'A'),
      IqraStep(arabic: 'ب', latin: 'Ba'),
      IqraStep(arabic: 'ت', latin: 'Ta'),
      IqraStep(arabic: 'ث', latin: 'Tsa'),
      IqraStep(arabic: 'ج', latin: 'Ja'),
      IqraStep(arabic: 'ح', latin: 'Ha'),
      IqraStep(arabic: 'خ', latin: 'Kho'),
      IqraStep(arabic: 'د', latin: 'Da'),
      IqraStep(arabic: 'ذ', latin: 'Dza'),
      IqraStep(arabic: 'ر', latin: 'Ro'),
      IqraStep(arabic: 'ز', latin: 'Za'),
      IqraStep(arabic: 'س', latin: 'Sa'),
      IqraStep(arabic: 'ش', latin: 'Sya'),
      IqraStep(arabic: 'ص', latin: 'Sho'),
      IqraStep(arabic: 'ض', latin: 'Dho'),
      IqraStep(arabic: 'ط', latin: 'Tho'),
      IqraStep(arabic: 'ظ', latin: 'Zho'),
      IqraStep(arabic: 'ع', latin: 'A'),
      IqraStep(arabic: 'غ', latin: 'Gho'),
      IqraStep(arabic: 'ف', latin: 'Fa'),
      IqraStep(arabic: 'ق', latin: 'Qo'),
      IqraStep(arabic: 'ك', latin: 'Ka'),
      IqraStep(arabic: 'ل', latin: 'La'),
      IqraStep(arabic: 'م', latin: 'Ma'),
      IqraStep(arabic: 'ن', latin: 'Na'),
      IqraStep(arabic: 'و', latin: 'Wa'),
      IqraStep(arabic: 'ه', latin: 'Ha'),
      IqraStep(arabic: 'ي', latin: 'Ya'),
    ],
  ),
  IqraLesson(
    level: 2,
    title: 'IQRA 2',
    description: 'Huruf Bersambung & Bacaan Mad (Panjang)',
    steps: [
      IqraStep(arabic: 'بَابَا', latin: 'Ba-Ba'),
      IqraStep(arabic: 'تَاتَا', latin: 'Ta-Ta'),
      IqraStep(arabic: 'نَانَا', latin: 'Na-Na'),
      IqraStep(arabic: 'يَايَا', latin: 'Ya-Ya'),
      IqraStep(arabic: 'جَاحَا', latin: 'Ja-Ha'),
    ],
  ),
  IqraLesson(
    level: 3,
    title: 'IQRA 3',
    description: 'Kasroh dan Dhommah',
    steps: [
      IqraStep(arabic: 'اِ اِيـ', latin: 'I - Ii'),
      IqraStep(arabic: 'بِ بِيـ', latin: 'Bi - Bii'),
      IqraStep(arabic: 'تِ تِيـ', latin: 'Ti - Tii'),
      IqraStep(arabic: 'اُ اُو', latin: 'U - Uu'),
    ],
  ),
  IqraLesson(
    level: 4,
    title: 'IQRA 4',
    description: 'Tanwin dan Sukun',
    steps: [
      IqraStep(arabic: 'اَنْ اِنْ اُنْ', latin: 'An In Un'),
      IqraStep(arabic: 'بَنْ بِنْ بُنْ', latin: 'Ban Bin Bun'),
    ],
  ),
  IqraLesson(
    level: 5,
    title: 'IQRA 5',
    description: 'Waqof dan Tasydid',
    steps: [
      IqraStep(arabic: 'اَبَّ اِبِّ اُبُّ', latin: 'Abba Ibbi Ubbu'),
    ],
  ),
  IqraLesson(
    level: 6,
    title: 'IQRA 6',
    description: 'Ghunnah dan Mad Lazim',
    steps: [
      IqraStep(arabic: 'اِنَّ اَمَّ', latin: 'Inna Amma'),
    ],
  ),
];
