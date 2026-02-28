import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/app_theme.dart';

class HolographicDisplay extends StatefulWidget {
  const HolographicDisplay({super.key});

  @override
  State<HolographicDisplay> createState() => _HolographicDisplayState();
}

class _HolographicDisplayState extends State<HolographicDisplay> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.electricCyan.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.electricCyan.withOpacity(0.05),
            blurRadius: 30,
            spreadRadius: 5,
          )
        ]
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background ambient core glow
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.electricCyan.withOpacity(0.15),
                  blurRadius: 80,
                  spreadRadius: 30,
                )
              ]
            ),
          ),
          
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                size: const Size(double.infinity, double.infinity),
                painter: HologramPainter(
                  rotation: _controller.value * 2 * math.pi,
                ),
              );
            },
          ),
          
          // Core futuristic text or icon
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.memory, color: AppTheme.electricCyan, size: 48),
              const SizedBox(height: 12),
              Text(
                'SYSTEM CORE // ACTIVE',
                style: TextStyle(
                  color: AppTheme.electricCyan,
                  fontSize: 14,
                  fontFamily: 'Courier',
                  fontWeight: FontWeight.bold,
                  letterSpacing: 6,
                  shadows: [
                    Shadow(
                      color: AppTheme.electricCyan,
                      blurRadius: 15,
                    )
                  ]
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'NEURAL LINK STABLE',
                style: TextStyle(
                  color: AppTheme.cyberLime.withOpacity(0.8),
                  fontSize: 10,
                  fontFamily: 'Courier',
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HologramPainter extends CustomPainter {
  final double rotation;

  HologramPainter({required this.rotation});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2.5;

    // Draw multiple holographic rings and spheres
    
    // 1. External scanner ring
    _drawRing(canvas, center, radius * 1.5, -rotation * 0.5, AppTheme.electricCyan.withOpacity(0.1), dashCount: 30, dashWidth: 20);
    
    // 2. Middle orbit ring
    _drawRing(canvas, center, radius * 1.25, rotation, AppTheme.cyberLime.withOpacity(0.15), dashCount: 12, dashWidth: 50);

    // 3. Inner orbit ring (faster)
    _drawRing(canvas, center, radius * 1.05, rotation * 2, AppTheme.electricCyan.withOpacity(0.2), dashCount: 60, dashWidth: 5);

    // 4. Outer Wireframe Sphere
    _drawSphere(canvas, center, radius, rotation, 20, 20, AppTheme.electricCyan.withOpacity(0.3));
    
    // 5. Inner Wireframe Sphere (Reverse rotation)
    _drawSphere(canvas, center, radius * 0.7, -rotation * 1.5, 12, 12, AppTheme.cyberLime.withOpacity(0.3));
  }
  
  void _drawRing(Canvas canvas, Offset center, double radius, double rotation, Color color, {required int dashCount, required double dashWidth}) {
     final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
      
     canvas.save();
     canvas.translate(center.dx, center.dy);
     
     // 3D Tilt perspective context (make it look like an orbital ring)
     canvas.scale(1.0, 0.4); 
     canvas.rotate(rotation);
     
     double circumference = 2 * math.pi * radius;
     double dashSpace = (circumference - (dashCount * dashWidth)) / dashCount;
     
     for (int i = 0; i < dashCount; i++) {
        final startAngle = (i * (dashWidth + dashSpace)) / radius;
        final sweepAngle = dashWidth / radius;
        canvas.drawArc(
          Rect.fromCircle(center: Offset.zero, radius: radius),
          startAngle,
          sweepAngle,
          false,
          paint,
        );
     }
     
     canvas.restore();
  }

  void _drawSphere(Canvas canvas, Offset center, double radius, double rotation, int latitudes, int longitudes, Color baseColor) {
    final paint = Paint()
      ..color = baseColor
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final List<List<math.Point<double>>> points = [];

    // Tilted Axis
    double tilt = math.pi / 6; // 30 degrees tilt

    // Calculate all 3D points
    for (int i = 0; i <= latitudes; i++) {
      final latAngle = math.pi * i / latitudes;
      final latSin = math.sin(latAngle);
      final latCos = math.cos(latAngle);

      final List<math.Point<double>> latPoints = [];
      for (int j = 0; j <= longitudes; j++) {
        final lonAngle = 2 * math.pi * j / longitudes;
        
        // Base sphere coordinates
        double x = radius * latSin * math.cos(lonAngle);
        double y = radius * latCos;
        double z = radius * latSin * math.sin(lonAngle);
        
        // Rotate sphere around its own vertical axis (Y-axis)
        double rx = x * math.cos(rotation) - z * math.sin(rotation);
        double ry = y;
        double rz = x * math.sin(rotation) + z * math.cos(rotation);
        
        // Tilt the entire sphere (Rotate around X-axis)
        double finalX = rx;
        double finalY = ry * math.cos(tilt) - rz * math.sin(tilt);
        // double finalZ = ry * math.sin(tilt) + rz * math.cos(tilt);

        // Project onto 2D plane
        double px = center.dx + finalX;
        double py = center.dy + finalY;
        
        latPoints.add(math.Point(px, py));
      }
      points.add(latPoints);
    }

    // Connect points to form wireframe meshes
    for (int i = 0; i < latitudes; i++) {
      for (int j = 0; j < longitudes; j++) {
        final p1 = points[i][j];
        final p2 = points[i + 1][j];
        final p3 = points[i][j + 1];
        
        // Latitude lines
        canvas.drawLine(Offset(p1.x, p1.y), Offset(p3.x, p3.y), paint);
        // Longitude lines
        canvas.drawLine(Offset(p1.x, p1.y), Offset(p2.x, p2.y), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant HologramPainter oldDelegate) {
    return oldDelegate.rotation != rotation;
  }
}
