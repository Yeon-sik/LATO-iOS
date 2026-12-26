import 'package:flutter/material.dart';

/// A landscape in place of data. It never draws a sample sleep interval.
class LatoNightSky extends StatelessWidget {
  const LatoNightSky({this.size = 166, super.key});

  final double size;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: const _NightSkyPainter());
}

class _NightSkyPainter extends CustomPainter {
  const _NightSkyPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const frame = Rect.fromLTWH(0, 0, 180, 180);
    canvas.save();
    canvas.scale(size.width / 180, size.height / 180);
    canvas.clipPath(Path()..addOval(frame));
    final paint = Paint();
    void sky(Rect bounds, List<Color> colors) {
      paint.shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: colors,
      ).createShader(bounds);
      canvas.drawRect(bounds, paint);
      paint.shader = null;
    }

    sky(const Rect.fromLTWH(0, 0, 180, 122), const [
      Color(0xFF27245A),
      Color(0xFF6756B4),
      Color(0xFFC39DDA),
      Color(0xFFFED6C8),
    ]);
    // The reflection begins at the horizon.
    sky(const Rect.fromLTWH(0, 121, 180, 59), const [
      Color(0xFFF6CACA),
      Color(0xFF9478C5),
      Color(0xFF50418F),
    ]);
    paint.color = const Color(0xFFFFF9F0);
    for (final point in const [
      Offset(32, 65),
      Offset(45, 39),
      Offset(60, 55),
      Offset(65, 17),
      Offset(76, 32),
      Offset(112, 23),
      Offset(125, 58),
      Offset(132, 30),
      Offset(152, 68),
      Offset(114, 78),
      Offset(83, 81),
      Offset(48, 81),
    ]) {
      canvas.drawCircle(point, 1.1, paint);
    }
    for (final point in const [
      Offset(56, 66),
      Offset(121, 42),
      Offset(89, 18),
    ]) {
      canvas.save();
      canvas.translate(point.dx, point.dy);
      canvas.drawPath(
        Path()
          ..moveTo(0, -4.8)
          ..quadraticBezierTo(.4, -.6, 3.6, 0)
          ..quadraticBezierTo(.4, .6, 0, 4.8)
          ..quadraticBezierTo(-.4, .6, -3.6, 0)
          ..quadraticBezierTo(-.4, -.6, 0, -4.8),
        paint,
      );
      canvas.restore();
    }
    canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        Path()
          ..addOval(Rect.fromCircle(center: const Offset(90, 53), radius: 20)),
        Path()
          ..addOval(Rect.fromCircle(center: const Offset(99, 46), radius: 18)),
      ),
      paint,
    );

    // Distant ridges and the two shores.
    canvas.drawPath(
      Path()
        ..moveTo(0, 85)
        ..cubicTo(34, 77, 52, 114, 97, 106)
        ..cubicTo(127, 102, 149, 75, 180, 82)
        ..lineTo(180, 122)
        ..lineTo(0, 122)
        ..close(),
      paint..color = const Color(0xFFA287C5),
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, 91)
        ..cubicTo(38, 88, 77, 123, 119, 117)
        ..lineTo(180, 110)
        ..lineTo(180, 122)
        ..lineTo(0, 122)
        ..close(),
      paint..color = const Color(0xFF7463AE),
    );
    canvas.drawPath(
      Path()
        ..moveTo(180, 89)
        ..cubicTo(146, 92, 132, 116, 82, 122)
        ..lineTo(180, 122)
        ..close(),
      paint..color = const Color(0xFF554591),
    );
    for (final (y, width) in const [
      (126.0, 12.0),
      (130.0, 7.0),
      (135.0, 10.0),
      (141.0, 4.0),
    ]) {
      canvas.drawLine(
        Offset(90 - width, y),
        Offset(90 + width, y),
        paint
          ..color = const Color(0xCCFFF2DD)
          ..strokeWidth = 1.4
          ..strokeCap = StrokeCap.round,
      );
    }
    canvas.drawPath(
      Path()
        ..moveTo(0, 102)
        ..cubicTo(35, 104, 46, 125, 78, 129)
        ..lineTo(0, 129)
        ..close(),
      paint..color = const Color(0xFF403578),
    );
    canvas.drawPath(
      Path()
        ..moveTo(180, 119)
        ..cubicTo(140, 119, 139, 140, 103, 146)
        ..lineTo(180, 146)
        ..close()
        ..moveTo(0, 138)
        ..cubicTo(46, 128, 78, 171, 149, 152)
        ..lineTo(180, 180)
        ..lineTo(0, 180)
        ..close(),
      paint..color = const Color(0xFF2B265F),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_NightSkyPainter oldDelegate) => false;
}
