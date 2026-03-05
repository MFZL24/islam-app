import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islam_project/core/theme/app_colors.dart';
import 'package:islam_project/features/quran/screens/quran_screen.dart';
import 'package:islam_project/features/prayer_times/screens/prayer_times_screen.dart';
import 'package:islam_project/features/wudhu/screens/wudhu_screen.dart';
import 'package:islam_project/features/doa/screens/doa_screen.dart';
import 'package:islam_project/features/qibla/screens/qibla_screen.dart';
import 'package:islam_project/features/tasbih/screens/tasbih_screen.dart';
import 'package:islam_project/features/calendar/screens/hijri_calendar_screen.dart';
import 'package:islam_project/features/prayer_times/screens/imsakiyah_screen.dart';
import 'package:islam_project/features/iqra/screens/iqra_screen.dart';
import 'package:islam_project/features/about/screens/about_screen.dart';
import 'package:islam_project/features/prayer_times/models/prayer_times_model.dart';
import 'package:islam_project/features/prayer_times/services/prayer_service.dart';
import 'package:intl/intl.dart';
import 'package:hijri/hijri_calendar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PrayerService _prayerService = PrayerService();
  PrayerTimes? _currentPrayerTimes;
  String _nextPrayerName = "Memuat...";
  String _nextPrayerTime = "--:--";
  String _remainingTime = "";
  String _currentTime = "";
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _loadPrayerTimes();
    _currentTime = DateFormat('HH:mm:ss').format(DateTime.now());
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _currentTime = DateFormat('HH:mm:ss').format(DateTime.now());
          if (_currentPrayerTimes != null) {
            _updateNextPrayer();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadPrayerTimes() async {
    final times = await _prayerService.getPrayerTimesByLocation();
    if (mounted) {
      setState(() {
        _currentPrayerTimes = times;
        _updateNextPrayer();
      });
    }
  }

  void _updateNextPrayer() {
    if (_currentPrayerTimes == null) return;

    final now = DateTime.now();

    Map<String, String> times = {
      'Subuh': _currentPrayerTimes!.subuh,
      'Dzuhur': _currentPrayerTimes!.dzuhur,
      'Ashar': _currentPrayerTimes!.ashar,
      'Maghrib': _currentPrayerTimes!.maghrib,
      'Isya': _currentPrayerTimes!.isya,
    };

    String? foundName;
    DateTime? foundTime;

    for (var entry in times.entries) {
      final timeParts = entry.value.split(':');
      final prayerTime = DateTime(
        now.year,
        now.month,
        now.day,
        int.parse(timeParts[0]),
        int.parse(timeParts[1]),
      );

      if (prayerTime.isAfter(now)) {
        foundName = entry.key;
        foundTime = prayerTime;
        break;
      }
    }

    // Jika semua sudah lewat, berarti Subuh besok
    if (foundName == null) {
      foundName = 'Subuh';
      final timeParts = times['Subuh']!.split(':');
      foundTime = DateTime(
        now.year,
        now.month,
        now.day + 1,
        int.parse(timeParts[0]),
        int.parse(timeParts[1]),
      );
    }

    if (foundTime == null) return;

    final diff = foundTime.difference(now);
    final hours = diff.inHours;
    final minutes = diff.inMinutes % 60;

    setState(() {
      _nextPrayerName = 'Waktu $foundName';
      _nextPrayerTime = times[foundName]!;
      _remainingTime =
          hours > 0 ? '$hours jam $minutes menit lagi' : '$minutes menit lagi';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                const SizedBox(height: 30),
                _buildPrayerTimesCard(),
                const SizedBox(height: 30),
                _buildMenuGrid(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Assalamualaikum',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Hamba Allah',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.calendar_today_outlined,
                    size: 14, color: AppColors.textSecondary.withOpacity(0.8)),
                const SizedBox(width: 6),
                Text(
                  '${HijriCalendar.now().toFormat('dd MMMM yyyy')} H / ${DateFormat('d MMM yyyy').format(DateTime.now())}',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AboutScreen()),
            );
          },
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.info_outline_rounded,
              color: AppColors.primary,
              size: 24,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPrayerTimesCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryLight, AppColors.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _nextPrayerName,
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _nextPrayerTime,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Waktu Sekarang',
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    _currentTime,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            _remainingTime,
            style: GoogleFonts.poppins(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuGrid(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {'title': 'Al-Quran', 'icon': Icons.menu_book, 'color': Colors.blue},
      {
        'title': 'Jadwal Sholat',
        'icon': Icons.access_time,
        'color': Colors.orange
      },
      {
        'title': 'Panduan Wudhu',
        'icon': Icons.water_drop,
        'color': Colors.cyan
      },
      {
        'title': 'Kumpulan Doa',
        'icon': Icons.volunteer_activism,
        'color': Colors.purple
      },
      {
        'title': 'Arah Kiblat',
        'icon': Icons.explore,
        'color': AppColors.primary
      },
      {'title': 'Tasbih', 'icon': Icons.fingerprint, 'color': Colors.teal},
      {
        'title': 'Kalender',
        'icon': Icons.calendar_month,
        'color': Colors.blueAccent
      },
      {'title': 'Imsakiyah', 'icon': Icons.timer, 'color': Colors.orange},
      {'title': 'Iqra', 'icon': Icons.menu_book, 'color': Colors.redAccent},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Menu Utama',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.85,
          ),
          itemCount: menuItems.length,
          itemBuilder: (context, index) {
            final item = menuItems[index];
            return _buildMenuCard(
                context, item['title'], item['icon'], item['color']);
          },
        ),
      ],
    );
  }

  Widget _buildMenuCard(
      BuildContext context, String title, IconData icon, Color color) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          if (title == 'Al-Quran') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const QuranScreen()),
            );
          } else if (title == 'Jadwal Sholat') {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const PrayerTimesScreen()),
            );
          } else if (title == 'Panduan Wudhu') {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const WudhuGuidanceScreen()),
            );
          } else if (title == 'Kumpulan Doa') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const DoaListScreen()),
            );
          } else if (title == 'Arah Kiblat') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const QiblaScreen()),
            );
          } else if (title == 'Tasbih') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const TasbihScreen()),
            );
          } else if (title == 'Kalender') {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const HijriCalendarScreen()),
            );
          } else if (title == 'Imsakiyah') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ImsakiyahScreen()),
            );
          } else if (title == 'Iqra') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const IqraScreen()),
            );
          }
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
