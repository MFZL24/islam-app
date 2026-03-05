import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/surah_model.dart';

class QuranService {
  static const String _jsonPath = 'assets/json/quran_full.json';

  Future<List<Surah>> getAllSurah() async {
    try {
      final String response = await rootBundle.loadString(_jsonPath);
      final Map<String, dynamic> data = json.decode(response);
      final List<dynamic> surahsJson = data['data'];
      return surahsJson.map((json) => Surah.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<Surah?> getSurahDetail(int number) async {
    try {
      final List<Surah> allSurahs = await getAllSurah();
      return allSurahs.firstWhere((surah) => surah.number == number);
    } catch (e) {
      return null;
    }
  }
}
