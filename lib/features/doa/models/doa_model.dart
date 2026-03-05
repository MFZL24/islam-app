class DoaModel {
  final String title;
  final String arabic;
  final String latin;
  final String translation;
  final String source;

  DoaModel({
    required this.title,
    required this.arabic,
    required this.latin,
    required this.translation,
    this.source = 'H.R. Bukhari & Muslim',
  });
}

final List<DoaModel> listDoa = [
  DoaModel(
    title: 'Doa Sebelum Makan',
    arabic:
        'اللَّهُمَّ بَارِكْ لَنَا فِيمَا رَزَقْتَنَا وَقِنَا عَذَابَ النَّارِ',
    latin: 'Allahumma barik lana fima razaqtana wa qina adzaban nar',
    translation:
        'Ya Allah, berkahilah kami atas rezeki yang telah Engkau berikan kepada kami dan jagalah kami dari siksa api neraka.',
  ),
  DoaModel(
    title: 'Doa Sesudah Makan',
    arabic:
        'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مُسْلِمِينَ',
    latin: 'Alhamdulillahilladzi ath\'amana wa saqana wa ja\'alana muslimin',
    translation:
        'Segala puji bagi Allah yang telah memberi kami makan dan minum, serta menjadikan kami termasuk golongan orang-orang muslim.',
  ),
  DoaModel(
    title: 'Doa Sebelum Tidur',
    arabic: 'بِاسْمِكَ اللَّهُمَّ أَحْيَا وَأَمُوتُ',
    latin: 'Bismika Allahumma ahya wa amut',
    translation: 'Dengan nama-Mu ya Allah aku hidup dan aku mati.',
  ),
  DoaModel(
    title: 'Doa Bangun Tidur',
    arabic:
        'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ',
    latin: 'Alhamdulillahilladzi ahyana ba\'da ma amatana wa ilaihin nusyur',
    translation:
        'Segala puji bagi Allah yang telah menghidupkan kami setelah mematikan kami dan kepada-Nya lah kami kembali.',
  ),
  DoaModel(
    title: 'Doa Masuk Masjid',
    arabic: 'اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ',
    latin: 'Allahummaf-tah lii abwaaba rahmatik',
    translation: 'Ya Allah, bukakanlah bagiku pintu-pintu rahmat-Mu.',
  ),
  DoaModel(
    title: 'Doa Keluar Masjid',
    arabic: 'اللَّهُمَّ إِنِّي أَسْأَلُكَ مِنْ فَضْلِكَ',
    latin: 'Allahumma inni as-aluka min fadhlik',
    translation: 'Ya Allah, sesungguhnya aku memohon keutamaan dari-Mu.',
  ),
  DoaModel(
    title: 'Doa Kedua Orang Tua',
    arabic:
        'رَبِّ اغْفِرْ لِي وَلِوَالِدَيَّ وَارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا',
    latin:
        'Rabbighfir lii waliwaalidayya warhamhumaa kamaa rabbayaanii shaghiiraa',
    translation:
        'Tuhanku, ampunilah dosaku dan dosa kedua orang tuaku. Sayangilah mereka berdua sebagaimana mereka berdua menyayangiku di waktu aku kecil.',
  ),
  DoaModel(
    title: 'Doa Kebaikan Dunia Akhirat',
    arabic:
        'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ',
    latin:
        'Rabbana atina fid-dunya hasanatan wa fil-akhirati hasanatan wa qina \'adzaban-nar',
    translation:
        'Ya Tuhan kami, berilah kami kebaikan di dunia dan kebaikan di akhirat, dan lindungilah kami dari azab neraka.',
  ),
];
