import 'dart:math' as math;

import 'package:flutter/material.dart';

enum LatoGlyph {
  today,
  diary,
  review,
  settings,
  bed,
  wake,
  pencil,
  cloud,
  moon,
  watch,
  calendar,
  plus,
  flag,
  appearance,
  phone,
  download,
  restore,
  file,
  upload,
}

/// JournalButton accepts an Icon and iOS uses its IconData to pick a UIKit
/// symbol. Flutter surfaces draw the same action with Lato's custom artwork.
class LatoActionIcon extends Icon {
  const LatoActionIcon(this.glyph, super.icon, {super.key});
  final LatoGlyph glyph;

  @override
  Widget build(BuildContext context) => LatoSymbol(glyph, size: 22);
}

/// Decorative symbol. Its surrounding action supplies the spoken label.
class LatoSymbol extends StatelessWidget {
  const LatoSymbol(
    this.glyph, {
    this.size,
    this.color,
    this.selected = false,
    super.key,
  });

  final LatoGlyph glyph;
  final double? size;
  final Color? color;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final ink = color ?? theme.color ?? Theme.of(context).colorScheme.primary;
    return SizedBox.square(
      dimension: size ?? theme.size ?? 24,
      child: CustomPaint(
        painter: _SymbolPainter(
          glyph,
          ink.withValues(alpha: ink.a * (theme.opacity ?? 1)),
          selected,
        ),
      ),
    );
  }
}

class _SymbolPainter extends CustomPainter {
  const _SymbolPainter(this.glyph, this.color, this.selected);

  final LatoGlyph glyph;
  final Color color;
  final bool selected;

  @override
  void paint(Canvas canvas, Size size) {
    final side = size.shortestSide;
    canvas.save();
    canvas.translate((size.width - side) / 2, (size.height - side) / 2);
    canvas.scale(side / 40);
    final line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = selected ? 3.1 : 2.65
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final ink = Paint()..color = color;
    final tint = Paint()
      ..color = color.withValues(alpha: color.a * (selected ? .36 : .15));

    void shape(Path path) {
      canvas.drawPath(path, tint);
      canvas.drawPath(path, line);
    }

    void stroke(double x, double y, double endX, double endY) {
      canvas.drawLine(Offset(x, y), Offset(endX, endY), line);
    }

    switch (glyph) {
      case LatoGlyph.today:
      case LatoGlyph.moon:
        shape(_crescent());
        if (glyph == LatoGlyph.today) {
          canvas.drawPath(
            Path()
              ..moveTo(28, 2)
              ..quadraticBezierTo(29, 9, 36, 10.5)
              ..quadraticBezierTo(29, 12, 28, 19)
              ..quadraticBezierTo(27, 12, 20, 10.5)
              ..quadraticBezierTo(27, 9, 28, 2),
            ink,
          );
        }
      case LatoGlyph.diary:
        shape(
          Path()
            ..moveTo(12, 4.5)
            ..lineTo(28, 4.5)
            ..quadraticBezierTo(33.5, 4.5, 33.5, 10)
            ..lineTo(33.5, 28.5)
            ..lineTo(10, 28.5)
            ..quadraticBezierTo(6.5, 28.5, 6.5, 32)
            ..lineTo(6.5, 10)
            ..quadraticBezierTo(6.5, 4.5, 12, 4.5),
        );
        stroke(13, 5, 13, 28);
        canvas.drawPath(
          Path()
            ..moveTo(6.5, 32)
            ..quadraticBezierTo(6.5, 35, 10, 35)
            ..lineTo(21, 35)
            ..moveTo(29, 35)
            ..lineTo(33, 35),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(21, 29)
            ..lineTo(21, 38)
            ..lineTo(24.5, 35.5)
            ..lineTo(28, 38)
            ..lineTo(28, 29),
          ink,
        );
        canvas.save();
        canvas.translate(15.5, 8.5);
        canvas.scale(.39);
        canvas.drawPath(_crescent(), ink);
        canvas.restore();
      case LatoGlyph.review:
        final rhythm = Path()
          ..moveTo(4, 24)
          ..cubicTo(7, 13, 11, 11, 17, 16)
          ..cubicTo(22, 20, 26, 16, 32, 7);
        canvas.drawPath(rhythm, line);
        canvas.drawPath(
          rhythm
            ..lineTo(35, 33)
            ..lineTo(4, 33)
            ..close(),
          tint,
        );
        canvas.drawCircle(const Offset(32, 7), 3.6, ink);
        stroke(5, 33, 35, 33);
        stroke(12, 23, 12, 27);
        stroke(20, 25, 20, 27);
        stroke(28, 20, 28, 27);
      case LatoGlyph.settings:
        shape(Path()..addRRect(_rounded(3.5, 5, 33, 30, 9)));
        for (final (x, y) in [(15.5, 14.5), (24.5, 25.5)]) {
          stroke(9.5, y, x - 3.7, y);
          stroke(x + 3.7, y, 30.5, y);
          canvas.drawCircle(Offset(x, y), 3.7, line);
        }
      case LatoGlyph.bed:
        canvas.drawPath(
          Path()
            ..moveTo(6, 21)
            ..lineTo(6, 12)
            ..quadraticBezierTo(6, 7, 11, 7)
            ..lineTo(29, 7)
            ..quadraticBezierTo(34, 7, 34, 12)
            ..lineTo(34, 21),
          line,
        );
        for (final x in [10.5, 21.5]) {
          shape(Path()..addRRect(_rounded(x, 13, 8, 8, 2.5)));
        }
        shape(Path()..addRRect(_rounded(3.5, 20, 33, 9, 3.5)));
        stroke(5, 28, 5, 33);
        stroke(35, 28, 35, 33);
      case LatoGlyph.wake:
        const center = Offset(20, 20);
        shape(Path()..addOval(Rect.fromCircle(center: center, radius: 8.5)));
        for (var i = 0; i < 8; i++) {
          final angle = i * math.pi / 4;
          canvas.drawLine(
            center + Offset.fromDirection(angle, 13.5),
            center + Offset.fromDirection(angle, i.isEven ? 17.5 : 16.5),
            line,
          );
        }
      case LatoGlyph.pencil:
        shape(
          Path()
            ..moveTo(5, 35)
            ..lineTo(7.5, 25)
            ..lineTo(26.5, 6)
            ..quadraticBezierTo(30, 2.5, 33.5, 6)
            ..quadraticBezierTo(37.5, 10, 34, 13.5)
            ..lineTo(15, 32.5)
            ..close(),
        );
        stroke(23, 10, 30, 17);
        stroke(8, 25, 15, 32);
      case LatoGlyph.cloud:
        shape(_cloud()..close());
        canvas.drawPath(
          Path()
            ..moveTo(11.5, 22)
            ..quadraticBezierTo(14, 25, 16.5, 22)
            ..moveTo(22, 22)
            ..quadraticBezierTo(24.5, 25, 27, 22),
          line,
        );
      case LatoGlyph.watch:
        canvas.drawPath(
          Path()
            ..moveTo(12, 8)
            ..lineTo(14, 3)
            ..lineTo(26, 3)
            ..lineTo(28, 8)
            ..moveTo(12, 32)
            ..lineTo(14, 37)
            ..lineTo(26, 37)
            ..lineTo(28, 32),
          line,
        );
        shape(Path()..addRRect(_rounded(7, 8, 26, 24, 8)));
        stroke(35.5, 16, 35.5, 20);
        stroke(20, 14, 20, 20);
        stroke(20, 20, 25, 23);
      case LatoGlyph.calendar:
        shape(Path()..addRRect(_rounded(5, 7, 30, 28, 7)));
        stroke(13, 4, 13, 11);
        stroke(27, 4, 27, 11);
        stroke(5, 16, 35, 16);
        for (final x in [13.0, 20.0, 27.0]) {
          canvas.drawCircle(Offset(x, 25), 1.9, ink);
        }
      case LatoGlyph.plus:
        stroke(20, 6, 20, 34);
        stroke(6, 20, 34, 20);
      case LatoGlyph.flag:
        shape(
          Path()
            ..moveTo(8, 7)
            ..cubicTo(18, 1, 24, 13, 34, 6)
            ..lineTo(34, 22)
            ..cubicTo(24, 29, 18, 17, 8, 23)
            ..close(),
        );
        stroke(8, 23, 8, 35);
      case LatoGlyph.appearance:
        shape(_crescent());
        canvas.drawCircle(const Offset(27, 12), 4.5, ink);
        stroke(27, 3, 27, 4);
        stroke(35, 12, 36, 12);
        stroke(33, 6, 34, 5);
      case LatoGlyph.phone:
        shape(Path()..addRRect(_rounded(9, 3, 22, 34, 6)));
        stroke(17, 8, 23, 8);
        stroke(17, 32, 23, 32);
      case LatoGlyph.download:
        shape(Path()..addRRect(_rounded(5, 27, 30, 7, 3.5)));
        stroke(20, 5, 20, 21);
        canvas.drawPath(
          Path()
            ..moveTo(12, 14)
            ..lineTo(20, 22)
            ..lineTo(28, 14),
          line,
        );
      case LatoGlyph.restore:
        canvas.drawArc(
          const Rect.fromLTWH(6, 6, 28, 28),
          -math.pi * .91,
          math.pi * 1.76,
          false,
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(5, 7)
            ..lineTo(5, 17)
            ..lineTo(15, 17),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(20, 13)
            ..lineTo(20, 21)
            ..lineTo(25, 24),
          line,
        );
      case LatoGlyph.file:
        shape(
          Path()
            ..moveTo(7, 10)
            ..quadraticBezierTo(7, 4, 13, 4)
            ..lineTo(23, 4)
            ..lineTo(33, 14)
            ..lineTo(33, 30)
            ..quadraticBezierTo(33, 36, 27, 36)
            ..lineTo(13, 36)
            ..quadraticBezierTo(7, 36, 7, 30)
            ..close(),
        );
        canvas.drawPath(
          Path()
            ..moveTo(23, 4)
            ..lineTo(23, 10)
            ..quadraticBezierTo(23, 14, 27, 14)
            ..lineTo(33, 14),
          line,
        );
        stroke(14, 21, 26, 21);
        stroke(14, 28, 22, 28);
      case LatoGlyph.upload:
        canvas.save();
        canvas.translate(0, -3);
        final cloud = _cloud();
        canvas.drawPath(cloud, tint);
        canvas.drawPath(cloud, line);
        canvas.restore();
        stroke(20, 17, 20, 35);
        canvas.drawPath(
          Path()
            ..moveTo(14, 23)
            ..lineTo(20, 17)
            ..lineTo(26, 23),
          line,
        );
    }
    canvas.restore();
  }

  static Path _crescent() => Path()
    ..moveTo(18, 5)
    ..cubicTo(1, 8, 2, 32, 19, 35)
    ..cubicTo(28, 36, 33, 30, 35, 23)
    ..cubicTo(22, 27, 15, 17, 18, 5)
    ..close();

  static Path _cloud() => Path()
    ..moveTo(11, 31)
    ..cubicTo(1, 31, 0, 17, 10, 16)
    ..cubicTo(13, 4, 29, 6, 30, 18)
    ..cubicTo(39, 18, 39, 31, 30, 31);

  static RRect _rounded(
    double x,
    double y,
    double w,
    double h,
    double radius,
  ) => RRect.fromRectAndRadius(
    Rect.fromLTWH(x, y, w, h),
    Radius.circular(radius),
  );

  @override
  bool shouldRepaint(_SymbolPainter oldDelegate) =>
      glyph != oldDelegate.glyph ||
      color != oldDelegate.color ||
      selected != oldDelegate.selected;
}
