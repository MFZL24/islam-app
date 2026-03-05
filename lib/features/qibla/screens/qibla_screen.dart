import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../core/theme/app_colors.dart';

class QiblaScreen extends StatefulWidget {
  const QiblaScreen({super.key});

  @override
  State<QiblaScreen> createState() => _QiblaScreenState();
}

class _QiblaScreenState extends State<QiblaScreen> {
  bool _hasPermissions = false;
  double? _qiblaDirection;
  double? _deviceHeading;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final status = await Permission.locationWhenInUse.request();
    if (status == PermissionStatus.granted) {
      setState(() {
        _hasPermissions = true;
      });
      _calculateQibla();
    }
  }

  Future<void> _calculateQibla() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.medium);

      // Kabah Coordinates
      const double kabahLat = 21.4225;
      const double kabahLong = 39.8262;

      double userLat = position.latitude * pi / 180;
      double userLong = position.longitude * pi / 180;
      double kLat = kabahLat * pi / 180;
      double kLong = kabahLong * pi / 180;

      double deltaLong = kLong - userLong;

      double y = sin(deltaLong) * cos(kLat);
      double x =
          cos(userLat) * sin(kLat) - sin(userLat) * cos(kLat) * cos(deltaLong);
      double bearing = atan2(y, x);

      setState(() {
        _qiblaDirection = (bearing * 180 / pi + 360) % 360;
      });
    } catch (e) {
      debugPrint("Error calculating Qibla: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Arah Kiblat',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        foregroundColor: AppColors.textPrimary,
      ),
      body: !_hasPermissions
          ? _buildPermissionDenied()
          : StreamBuilder<CompassEvent>(
              stream: FlutterCompass.events,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                _deviceHeading = snapshot.data?.heading;

                if (_deviceHeading == null) {
                  return const Center(
                      child: Text("Device does not have sensors"));
                }

                return _buildCompass();
              },
            ),
    );
  }

  Widget _buildPermissionDenied() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.location_off_rounded, size: 80, color: Colors.grey),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              'Aplikasi membutuhkan izin lokasi untuk menentukan arah Kiblat.',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(color: AppColors.textSecondary),
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: _checkPermissions,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            child: Text('Beri Izin',
                style: GoogleFonts.poppins(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildCompass() {
    // Rotation logic
    // The compass points to North. We need to rotate the needle to Mecca.
    double qiblaAngle = 0;
    if (_qiblaDirection != null && _deviceHeading != null) {
      qiblaAngle = ((_qiblaDirection! - _deviceHeading!) * (pi / 180) * -1);
    }

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Sesuaikan Posisi HP',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Posisikan HP Anda secara datar (horizontal)',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 60),
          Stack(
            alignment: Alignment.center,
            children: [
              // Compass Dial
              Transform.rotate(
                angle: ((_deviceHeading ?? 0) * (pi / 180) * -1),
                child: Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: AppColors.primary.withOpacity(0.2), width: 8),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 20,
                        spreadRadius: 5,
                      )
                    ],
                  ),
                  child: CustomPaint(
                    painter: CompassDialPainter(),
                  ),
                ),
              ),
              // Direction Needle (Mecca Pointer)
              Transform.rotate(
                angle: qiblaAngle,
                child: Column(
                  children: [
                    Container(
                      width: 10,
                      height: 120,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(10)),
                      ),
                    ),
                    _buildKaabaPointer(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
              // Center point
              Container(
                width: 15,
                height: 15,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 60),
          if (_qiblaDirection != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Sudut Kiblat: ${_qiblaDirection!.toStringAsFixed(1)}°',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                  fontSize: 16,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildKaabaPointer() {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Garis Emas Kiswah
              Positioned(
                top: 8,
                left: 0,
                right: 0,
                child: Container(
                  height: 3,
                  color: const Color(0xFFFFD700),
                ),
              ),
              // Pintu Ka'bah
              Positioned(
                bottom: 5,
                left: 15,
                right: 15,
                child: Container(
                  height: 10,
                  color: const Color(0xFFFFD700).withOpacity(0.8),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CompassDialPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double centerX = size.width / 2;
    final double centerY = size.height / 2;
    final double radius = min(centerX, centerY);

    final Paint paint = Paint()
      ..color = Colors.grey.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final TextPainter textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    for (int i = 0; i < 360; i += 30) {
      double angle = i * pi / 180;
      double startX = centerX + (radius - 15) * sin(angle);
      double startY = centerY - (radius - 15) * cos(angle);
      double endX = centerX + radius * sin(angle);
      double endY = centerY - radius * cos(angle);

      canvas.drawLine(Offset(startX, startY), Offset(endX, endY), paint);

      // Draw Labels
      String label = '';
      if (i == 0) {
        label = 'N';
      } else if (i == 90) {
        label = 'E';
      } else if (i == 180) {
        label = 'S';
      } else if (i == 270) {
        label = 'W';
      }

      if (label.isNotEmpty) {
        textPainter.text = TextSpan(
          text: label,
          style: GoogleFonts.poppins(
            color: label == 'N' ? Colors.red : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        );
        textPainter.layout();
        textPainter.paint(
          canvas,
          Offset(centerX + (radius - 40) * sin(angle) - textPainter.width / 2,
              centerY - (radius - 40) * cos(angle) - textPainter.height / 2),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
