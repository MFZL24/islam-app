class PrayerTimes {
  final String date;
  final String subuh;
  final String dzuhur;
  final String ashar;
  final String maghrib;
  final String isya;
  final String? imsak;
  final String? terbit;

  PrayerTimes({
    required this.date,
    required this.subuh,
    required this.dzuhur,
    required this.ashar,
    required this.maghrib,
    required this.isya,
    this.imsak,
    this.terbit,
  });

  factory PrayerTimes.fromJson(Map<String, dynamic> json) {
    return PrayerTimes(
      date: json['tanggal'] ?? '',
      subuh: json['subuh'] ?? '',
      dzuhur: json['dzuhur'] ?? '',
      ashar: json['ashar'] ?? '',
      maghrib: json['maghrib'] ?? '',
      isya: json['isya'] ?? '',
      imsak: json['imsak'],
      terbit: json['terbit'],
    );
  }
}
