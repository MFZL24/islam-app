import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/prayer_times_model.dart';
import 'package:intl/intl.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/foundation.dart';

class PrayerService {
  static const String baseUrl = 'https://api.myquran.com/v2/sholat/jadwal';

  Future<PrayerTimes?> getPrayerTimesByLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return getPrayerTimes();
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return getPrayerTimes();
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return getPrayerTimes();
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
        timeLimit: const Duration(seconds: 10),
      );

      // Gunakan API Aladhan agar sesuai dengan koordinat real lokasi user
      final url = Uri.parse(
          'https://api.aladhan.com/v1/timings/${DateTime.now().millisecondsSinceEpoch ~/ 1000}?latitude=${position.latitude}&longitude=${position.longitude}&method=11');

      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final timings = data['data']['timings'];
        return PrayerTimes(
          date: DateFormat('dd-MM-yyyy').format(DateTime.now()),
          subuh: timings['Fajr'],
          dzuhur: timings['Dhuhr'],
          ashar: timings['Asr'],
          maghrib: timings['Maghrib'],
          isya: timings['Isha'],
          imsak: timings['Imsak'],
          terbit: timings['Sunrise'],
        );
      }
      return getPrayerTimes();
    } catch (e) {
      debugPrint("Error fetching prayer times: $e");
      return getPrayerTimes();
    }
  }

  Future<PrayerTimes?> getPrayerTimes({String cityId = '1301'}) async {
    try {
      final now = DateTime.now();
      final year = now.year;
      final month = DateFormat('MM').format(now);
      final day = DateFormat('dd').format(now);

      final response = await http
          .get(
            Uri.parse('$baseUrl/$cityId/$year/$month/$day'),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == true) {
          final jadwal = data['data']['jadwal'];
          return PrayerTimes.fromJson(jadwal);
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
