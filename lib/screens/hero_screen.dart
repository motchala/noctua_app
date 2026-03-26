import 'package:flutter/material.dart';
import 'dart:math' as math;

class HeroScreen extends StatelessWidget {
  const HeroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F0),
      body: Stack(
        children: [
          // Contour line background
          CustomPaint(
            size: Size.infinite,
            painter: _ContourPainter(),
          ),

          // Main content — full width, centered
          SafeArea(
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(flex: 2),

                  // Logo + Title + Subtitle block
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Noctua owl logo
                        SizedBox(
                          width: 84,
                          height: 62,
                          child: CustomPaint(painter: _OwlLogoPainter()),
                        ),

                        const SizedBox(height: 32),

                        // Welcome title
                        const Text(
                          'Welcome to Noctua',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF111111),
                            letterSpacing: -0.5,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Subtitle lines
                        const Text(
                          'Lose yourself in the frequency',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: Color(0xFF555555),
                            height: 1.5,
                          ),
                        ),
                        const Text(
                          'Hear what the world misses',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: Color(0xFF555555),
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 44),

                        // Listen Now button
                        SizedBox(
                          width: 210,
                          height: 54,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushReplacementNamed(context, '/main');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1A1A1A),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              'Listen Now',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(flex: 3),

                  // Bottom pill indicator
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    width: 80,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//  Contour Background Painter 

class _ContourPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF111111).withOpacity(0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final rng = math.Random(42);

    for (int i = 0; i < 14; i++) {
      final baseY = size.height * 0.25 + i * (size.height * 0.07);
      final path = Path();
      path.moveTo(0, baseY);

      double x = 0;
      double y = baseY;
      while (x < size.width) {
        final step = 40.0 + rng.nextDouble() * 60;
        final dy = (rng.nextDouble() - 0.5) * 28;
        path.quadraticBezierTo(
          x + step / 2,
          y + dy * 1.5,
          x + step,
          y + dy,
        );
        x += step;
        y += dy;
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

//  Owl Logo Painter 

class _OwlLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = const Color(0xFF1A1A1A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = const Color(0xFF1A1A1A)
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    //  Left wing 
    final leftWing = Path()
      ..moveTo(w * 0.50, h * 0.54)
      ..cubicTo(w * 0.38, h * 0.36, w * 0.10, h * 0.22, w * 0.00, h * 0.56)
      ..cubicTo(w * 0.08, h * 0.73, w * 0.28, h * 0.66, w * 0.50, h * 0.54);
    canvas.drawPath(leftWing, strokePaint);

    //  Right wing 
    final rightWing = Path()
      ..moveTo(w * 0.50, h * 0.54)
      ..cubicTo(w * 0.62, h * 0.36, w * 0.90, h * 0.22, w * 1.00, h * 0.56)
      ..cubicTo(w * 0.92, h * 0.73, w * 0.72, h * 0.66, w * 0.50, h * 0.54);
    canvas.drawPath(rightWing, strokePaint);

    //  Head arc 
    final head = Path()
      ..moveTo(w * 0.36, h * 0.54)
      ..cubicTo(w * 0.36, h * 0.16, w * 0.64, h * 0.16, w * 0.64, h * 0.54);
    canvas.drawPath(head, strokePaint);

    //  Left ear tuft 
    final leftTuft = Path()
      ..moveTo(w * 0.39, h * 0.20)
      ..lineTo(w * 0.34, h * 0.04)
      ..lineTo(w * 0.45, h * 0.18);
    canvas.drawPath(leftTuft, strokePaint);

    //  Right ear tuft 
    final rightTuft = Path()
      ..moveTo(w * 0.61, h * 0.20)
      ..lineTo(w * 0.66, h * 0.04)
      ..lineTo(w * 0.55, h * 0.18);
    canvas.drawPath(rightTuft, strokePaint);

    //  Eye rings 
    canvas.drawCircle(Offset(w * 0.415, h * 0.38), 7.0, strokePaint);
    canvas.drawCircle(Offset(w * 0.585, h * 0.38), 7.0, strokePaint);

    //  Pupils 
    canvas.drawCircle(Offset(w * 0.415, h * 0.38), 3.0, fillPaint);
    canvas.drawCircle(Offset(w * 0.585, h * 0.38), 3.0, fillPaint);

    //  Beak 
    final beak = Path()
      ..moveTo(w * 0.44, h * 0.49)
      ..lineTo(w * 0.50, h * 0.57)
      ..lineTo(w * 0.56, h * 0.49)
      ..close();
    canvas.drawPath(beak, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
