class WudhuStep {
  final String title;
  final String description;
  final String arabic;
  final String latin;
  final String imagePath;

  WudhuStep({
    required this.title,
    required this.description,
    required this.arabic,
    required this.latin,
    required this.imagePath,
  });
}

final List<WudhuStep> wudhuSteps = [
  WudhuStep(
    title: 'Niat & Mencuci Tangan',
    description:
        'Membaca Basmalah dan niat dalam hati, lalu mencuci kedua telapak tangan sebanyak 3 kali.',
    arabic: 'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
    latin: 'Bismillahirrahmanirrahim',
    imagePath: 'assets/images/wudhu_1.png',
  ),
  WudhuStep(
    title: 'Berkumur-kumur',
    description:
        'Mengambil air dengan tangan kanan kemudian memasukkannya ke dalam mulut untuk berkumur sebanyak 3 kali.',
    arabic: 'الْمَضْمَضَةُ',
    latin: 'Al-Madhmadha',
    imagePath: 'assets/images/wudhu_2.png',
  ),
  WudhuStep(
    title: 'Membersihkan Hidung',
    description:
        'Menghirup air ke dalam hidung (Istinsyaq) dan mengeluarkannya (Istintsyar) sebanyak 3 kali.',
    arabic: 'الِاسْتِنْشَاقُ',
    latin: 'Al-Istinsyaq',
    imagePath: 'assets/images/wudhu_3.png',
  ),
  WudhuStep(
    title: 'Membasuh Wajah',
    description:
        'Membasuh seluruh permukaan wajah mulai dari tempat tumbuhnya rambut kepala hingga dagu sebanyak 3 kali.',
    arabic: 'غَسْلُ الْوَجْهِ',
    latin: 'Ghaslul Wajhi',
    imagePath: 'assets/images/wudhu_1.png', // Placeholder
  ),
  WudhuStep(
    title: 'Membasuh Tangan',
    description:
        'Membasuh kedua tangan sampai ke siku, dimulai dari tangan kanan lalu tangan kiri sebanyak 3 kali.',
    arabic: 'غَسْلُ الْيَدَيْنِ إِلَى الْمِرْفَقَيْنِ',
    latin: 'Ghaslul yadayni ilal mirfaqayn',
    imagePath: 'assets/images/wudhu_1.png', // Placeholder
  ),
  WudhuStep(
    title: 'Mengusap Kepala',
    description:
        'Mengusap sebagian atau seluruh kepala dengan tangan yang telah dibasahi air sebanyak 1 kali.',
    arabic: 'مَسْحُ الرَّأْسِ',
    latin: 'Mas-hur Ra’si',
    imagePath: 'assets/images/wudhu_1.png', // Placeholder
  ),
  WudhuStep(
    title: 'Membersihkan Telinga',
    description:
        'Mengusap bagian dalam telinga dengan jari telunjuk dan bagian luar dengan ibu jari sebanyak 1 kali.',
    arabic: 'مَسْحُ الْأُذُنَيْنِ',
    latin: 'Mas-hul udzunayn',
    imagePath: 'assets/images/wudhu_1.png', // Placeholder
  ),
  WudhuStep(
    title: 'Membasuh Kaki',
    description:
        'Membasuh kedua kaki sampai mata kaki, dimulai dari kaki kanan lalu kaki kiri sebanyak 3 kali.',
    arabic: 'غَسْلُ الرِّجْلَيْنِ إِلَى الْكَعْبَيْنِ',
    latin: 'Ghaslur rijayni ilal ka’bayn',
    imagePath: 'assets/images/wudhu_1.png', // Placeholder
  ),
];
