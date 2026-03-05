import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import '../../../core/theme/app_colors.dart';
import '../../prayer_times/models/prayer_times_model.dart';
import '../../prayer_times/services/prayer_service.dart';

class ImsakiyahScreen extends StatefulWidget {
  const ImsakiyahScreen({super.key});

  @override
  State<ImsakiyahScreen> createState() => _ImsakiyahScreenState();
}

class _ImsakiyahScreenState extends State<ImsakiyahScreen> {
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
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
        timeLimit: const Duration(seconds: 10),
      );

      // Geocoding simple
      final geoUrl = Uri.parse(
          'https://nominatim.openstreetmap.org/reverse?format=json&lat=${position.latitude}&lon=${position.longitude}&zoom=10');
      final geoRes =
          await http.get(geoUrl, headers: {'User-Agent': 'IslamApp'});
      if (geoRes.statusCode == 200) {
        final data = json.decode(geoRes.body);
        final city = data['address']['city'] ??
            data['address']['town'] ??
            "Lokasi Terdeteksi";
        setState(() => _locationName = city);
      }

      // Get Prayer Times
      final url = Uri.parse(
          'https://api.aladhan.com/v1/timings/${DateTime.now().millisecondsSinceEpoch ~/ 1000}?latitude=${position.latitude}&longitude=${position.longitude}&method=11');
      final response = await http.get(url);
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
          imsak: timings[
              'Imsak'], // Adding Imsak here (requires model update or different way)
        );
      }
      return _prayerService.getPrayerTimes();
    } catch (e) {
      return _prayerService.getPrayerTimes();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Jadwal Imsakiyah',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        foregroundColor: AppColors.textPrimary,
      ),
      body: FutureBuilder<PrayerTimes?>(
        future: _prayerTimesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text("Gagal memuat jadwal"));
          }

          final times = snapshot.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        _locationName,
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        DateFormat('EEEE, d MMMM yyyy').format(DateTime.now()),
                        style:
                            GoogleFonts.poppins(color: AppColors.textSecondary),
                      ),
                      const Divider(height: 48),
                      _buildImsakRow('Imsak', times.imsak ?? '-',
                          isHighlighted: true),
                      const SizedBox(height: 16),
                      _buildImsakRow('Subuh', times.subuh),
                      const SizedBox(height: 16),
                      _buildImsakRow('Terbit', '-', isGray: true),
                      const SizedBox(height: 16),
                      _buildImsakRow('Dzuhur', times.dzuhur),
                      const SizedBox(height: 16),
                      _buildImsakRow('Ashar', times.ashar),
                      const SizedBox(height: 16),
                      _buildImsakRow('Maghrib', times.maghrib),
                      const SizedBox(height: 16),
                      _buildImsakRow('Isya', times.isya),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  '* Jadwal berdasarkan koordinat lokasi Anda saat ini.',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildImsakRow(String name, String time,
      {bool isHighlighted = false, bool isGray = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: isHighlighted
            ? AppColors.primary.withOpacity(0.05)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: isHighlighted
            ? Border.all(color: AppColors.primary.withOpacity(0.2))
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: isHighlighted ? FontWeight.bold : FontWeight.w500,
              color: isGray ? Colors.grey : AppColors.textPrimary,
            ),
          ),
          Text(
            time,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isHighlighted ? AppColors.primary : AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
