import 'package:flutter/material.dart';

/// The face is decorative. Its button or diary day announces the score.
class LatoMoonFace extends StatelessWidget {
  const LatoMoonFace({
    required this.score,
    required this.size,
    this.selected = false,
    super.key,
  }) : assert(score >= 1 && score <= 5);

  final int score;
  final double size;
  final bool selected;

  static const _labels = ['많이 피곤해요', '조금 피곤해요', '보통이에요', '개운해요', '아주 개운해요'];

  static String label(int score) => _labels[score - 1];

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(size),
    painter: _MoonPainter(score, selected, Theme.of(context).colorScheme),
  );
}

class _MoonPainter extends CustomPainter {
  const _MoonPainter(this.score, this.selected, this.colors);

  final int score;
  final bool selected;
  final ColorScheme colors;

  // Reuse the same 64-unit silhouette in the date grid and the full picker.
  static final _moon = Path()
    ..moveTo(38, 7)
    ..cubicTo(26, 3, 9, 10, 6, 27)
    ..cubicTo(1, 55, 36, 66, 51, 47)
    ..cubicTo(55, 42, 56, 37, 56, 31)
    ..cubicTo(40, 34, 31, 19, 38, 7)
    ..close();

  static final _eyes = [
    Path()
      ..moveTo(13, 32)
      ..quadraticBezierTo(16, 36, 20, 33)
      ..moveTo(29, 33)
      ..quadraticBezierTo(32, 36, 36, 32),
    Path()
      ..moveTo(13, 32)
      ..lineTo(20, 33)
      ..moveTo(30, 33)
      ..lineTo(36, 32),
    Path()
      ..moveTo(17, 31)
      ..lineTo(17, 34)
      ..moveTo(33, 31)
      ..lineTo(33, 34),
    Path()
      ..moveTo(14, 33)
      ..quadraticBezierTo(17, 27, 20, 33)
      ..moveTo(30, 33)
      ..quadraticBezierTo(33, 27, 36, 33),
    Path()
      ..moveTo(13, 33)
      ..quadraticBezierTo(17, 25, 21, 33)
      ..moveTo(30, 33)
      ..quadraticBezierTo(34, 25, 38, 33),
  ];
  static final _mouths = [
    Path()
      ..moveTo(20, 45)
      ..quadraticBezierTo(25, 37, 31, 44),
    Path()
      ..moveTo(21, 42)
      ..quadraticBezierTo(25, 39, 30, 41),
    Path()
      ..moveTo(22, 41)
      ..lineTo(29, 41),
    Path()
      ..moveTo(21, 40)
      ..quadraticBezierTo(26, 46, 31, 39),
    Path()
      ..moveTo(20, 39)
      ..quadraticBezierTo(26, 54, 32, 39)
      ..close(),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final small = size.shortestSide < 32;
    final primary = colors.primary;
    final ink = selected ? colors.onPrimary : colors.onPrimaryContainer;
    final fill = Paint()
      ..color = selected
          ? primary
          : Color.lerp(colors.surface, colors.primaryContainer, .64)!;
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..color = selected ? primary : Color.lerp(primary, colors.surface, .22)!
      ..strokeWidth = small ? 2.7 : 2.3;
    canvas.save();
    canvas.scale(size.width / 64, size.height / 64);
    canvas.drawPath(_moon, fill);
    canvas.drawPath(_moon, line);
    canvas.drawPath(
      _eyes[score - 1],
      line
        ..color = ink
        ..strokeWidth = small ? 4.1 : 3.3,
    );
    final mouth = _mouths[score - 1];
    if (score == 5) canvas.drawPath(mouth, fill..color = ink);
    canvas.drawPath(mouth, line..strokeWidth = small ? 3.5 : 2.7);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MoonPainter oldDelegate) =>
      oldDelegate.score != score ||
      oldDelegate.selected != selected ||
      oldDelegate.colors != colors;
}
