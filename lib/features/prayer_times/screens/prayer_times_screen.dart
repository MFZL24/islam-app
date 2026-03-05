import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../models/prayer_times_model.dart';
import 'package:islam_project/features/prayer_times/services/prayer_service.dart';
import 'package:intl/intl.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class PrayerTimesScreen extends StatefulWidget {
  const PrayerTimesScreen({super.key});

  @override
  State<PrayerTimesScreen> createState() => _PrayerTimesScreenState();
}

class _PrayerTimesScreenState extends State<PrayerTimesScreen> {
  final PrayerService _prayerService = PrayerService();
  late Future<PrayerTimes?> _prayerTimesFuture;
  String _locationName = "Mencari Lokasi...";

  @override
  void initState() {
    super.initState();
    _prayerTimesFuture = _getPrayerTimesWithLocation();
  }

  Future<PrayerTimes?> _getPrayerTimesWithLocation() async {
    try {
      // 1. Cek apakah layanan lokasi aktif
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _locationName = "GPS Mati. Klik untuk aktifkan.");
        await Geolocator.openLocationSettings();
        return _prayerService.getPrayerTimes();
      }

      // 2. Izin Lokasi
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() => _locationName = "Izin Lokasi Ditolak");
          return _prayerService.getPrayerTimes();
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() => _locationName = "Izin Ditolak Permanen");
        return _prayerService.getPrayerTimes();
      }

      // 3. Dapatkan lokasi (Utamakan kecepatan)
      setState(() => _locationName = "Mencari Lokasi...");
      Position? position;

      try {
        // Coba posisi terakhir dulu agar instan
        position = await Geolocator.getLastKnownPosition();

        // Jika tidak ada atau sudah terlalu lama (> 30 mnt), minta posisi baru
        // Kita gunakan accuracy medium agar WiFi bisa membantu deteksi jika GPS lemah
        position ??= await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.medium,
          timeLimit: const Duration(seconds: 10),
        );
      } catch (e) {
        debugPrint("GPS Timeout/Error: $e");
      }

      if (position == null) {
        setState(() => _locationName = "Gagal Deteksi GPS (Default Jakarta)");
        return _prayerService.getPrayerTimes();
      }

      // 4. Identifikasi Nama Kota (Butuh Internet)
      setState(() => _locationName = "Bireuen / Mengidentifikasi...");
      try {
        final geoUrl = Uri.parse(
            'https://nominatim.openstreetmap.org/reverse?format=json&lat=${position.latitude}&lon=${position.longitude}&zoom=10');
        final geoResponse = await http.get(geoUrl, headers: {
          'User-Agent': 'IslamApp-Flutter-Bireuen',
          'Accept-Language': 'id'
        }).timeout(const Duration(seconds: 5));

        if (geoResponse.statusCode == 200) {
          final geoData = json.decode(geoResponse.body);
          final address = geoData['address'];
          final city = address['city'] ??
              address['town'] ??
              address['village'] ??
              address['county'] ??
              address['state'] ??
              "Lokasi Terdeteksi";
          setState(() => _locationName = city);
        }
      } catch (e) {
        // Jika internet lambat untuk geocoding, tetap lanjut ke jadwal sholat
        debugPrint("Geocoding Error: $e");
      }

      // 5. Ambil Jadwal dari Aladhan (Koordinat Real)
      final url = Uri.parse(
          'https://api.aladhan.com/v1/timings/${DateTime.now().millisecondsSinceEpoch ~/ 1000}?latitude=${position.latitude}&longitude=${position.longitude}&method=11');
      final response = await http.get(url).timeout(const Duration(seconds: 15));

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
        );
      }
      return _prayerService.getPrayerTimes();
    } catch (e) {
      debugPrint("Global Location Error: $e");
      setState(() => _locationName = "Gagal Deteksi / Gunakan Default");
      return _prayerService.getPrayerTimes();
    }
  }

  @override
  Widget build(BuildContext context) {
    String currentDate =
        DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(DateTime.now());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            actions: [
              IconButton(
                onPressed: () {
                  setState(() {
                    _prayerTimesFuture = _getPrayerTimesWithLocation();
                  });
                },
                icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              )
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.primaryLight, AppColors.primary],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 40),
                    Text(
                      'Jadwal Sholat',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      _locationName,
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currentDate,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  FutureBuilder<PrayerTimes?>(
                    future: _prayerTimesFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError ||
                          !snapshot.hasData ||
                          snapshot.data == null) {
                        return Center(
                          child: Text(
                            'Gagal memuat jadwal. Pastikan koneksi internet aktif.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(color: Colors.red),
                          ),
                        );
                      }

                      final times = snapshot.data!;
                      return Column(
                        children: [
                          _buildPrayerItem(
                              'Subuh', times.subuh, Icons.wb_twilight_rounded),
                          _buildPrayerItem(
                              'Dzuhur', times.dzuhur, Icons.wb_sunny_rounded),
                          _buildPrayerItem(
                              'Ashar', times.ashar, Icons.wb_cloudy_rounded),
                          _buildPrayerItem(
                              'Maghrib', times.maghrib, Icons.nightlight_round),
                          _buildPrayerItem(
                              'Isya', times.isya, Icons.dark_mode_rounded),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerItem(String name, String time, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primary, size: 24),
          ),
          const SizedBox(width: 16),
          Text(
            name,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const Spacer(),
          Text(
            time,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
