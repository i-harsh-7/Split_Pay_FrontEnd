import 'package:flutter/material.dart';

class WavyBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD6E2FF).withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    for (int i = 0; i < 15; i++) {
      final path = Path();
      path.moveTo(size.width * -0.2, size.height * (i / 15.0));
      path.cubicTo(
        size.width * 0.3,
        size.height * (i / 15.0) - (50 * (i % 2 == 0 ? 1 : -1)),
        size.width * 0.7,
        size.height * (i / 15.0) + (50 * (i % 2 == 0 ? 1 : -1)),
        size.width * 1.2,
        size.height * (i / 15.0),
      );
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class WavyClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height * 0.85);
    path.quadraticBezierTo(
        size.width / 2, size.height, size.width, size.height * 0.85);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class WavyHeader extends StatelessWidget {
  final String? title;
  final double heightFactor; // NEW: controls % of screen height

  const WavyHeader({super.key, this.title, this.heightFactor = 0.30});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      height: screenHeight * heightFactor,
      child: ClipPath(
        clipper: WavyClipper(),
        child: Container(
          color: const Color(0xFF6A84FF),
          child: CustomPaint(
            painter: WavyBackgroundPainter(),
            child: Center(
              child: title == null
                  ? Icon(Icons.account_balance_wallet_outlined,
                  color: Colors.white.withOpacity(0.9), size: 70)
                  : Text(
                title!,
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}