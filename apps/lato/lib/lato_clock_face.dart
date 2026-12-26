import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'lato_symbol.dart';

class LatoMoon extends StatelessWidget {
  const LatoMoon({super.key});

  @override
  Widget build(BuildContext context) {
    return LatoSymbol(
      LatoGlyph.today,
      size: 32,
      selected: true,
      color: Theme.of(context).colorScheme.primary,
    );
  }
}

/// A 12-hour dial. The hand positions are wall times, not a percentage
/// derived from sleep duration or the user's goal.
class LatoClockFace extends StatelessWidget {
  const LatoClockFace({
    required this.center,
    this.start,
    this.end,
    this.diameter = 300,
    this.compact = false,
    super.key,
  });

  final Widget center;
  final DateTime? start;
  final DateTime? end;
  final double diameter;

  /// The smaller onboarding illustration leaves out the minute ticks and rim.
  final bool compact;

  static double _trackRadius(bool compact) => compact ? 138 : 133;
  static const _capRadius = 18.0;

  static double _angle(DateTime t) =>
      ((t.hour % 12) * 60 + t.minute) * math.pi / 360 - math.pi / 2;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final from = start;
    final to = end;
    final begin = from == null ? null : _angle(from);
    final finish = to == null ? null : _angle(to);
    final span = begin == null || finish == null
        ? 0.0
        : (finish - begin) % (math.pi * 2);
    final trackRadius = _trackRadius(compact);
    // Leave enough room for both circular markers at short and near-12h spans.
    final showCaps = 2 * trackRadius * math.sin(span / 2) > 2 * _capRadius + 2;
    final dark = colors.brightness == Brightness.dark;
    final face = colors.surfaceContainer;
    Widget cap(double angle, LatoGlyph icon) {
      return Positioned(
        left: 160 + math.cos(angle) * trackRadius - _capRadius,
        top: 160 + math.sin(angle) * trackRadius - _capRadius,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: face,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF221746)
                    .withValues(alpha: dark ? .55 : .22),
                offset: const Offset(0, 2),
                blurRadius: 6,
              ),
            ],
          ),
          child: SizedBox.square(
            dimension: 2 * _capRadius,
            child: Center(
              child: LatoSymbol(
                icon,
                size: 23,
                color: icon == LatoGlyph.wake
                    ? (dark ? const Color(0xFFFFBF99) : const Color(0xFFAA4A21))
                    : colors.primary,
                selected: true,
              ),
            ),
          ),
        ),
      );
    }

    return Center(
      child: SizedBox.square(
        dimension: diameter,
        child: FittedBox(
          child: SizedBox.square(
            dimension: 320,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _ClockPainter(
                      colors,
                      compact
                          ? Theme.of(context).scaffoldBackgroundColor
                          : face,
                      begin,
                      span,
                      compact,
                      Theme.of(context).textTheme.labelLarge?.fontFamily,
                    ),
                  ),
                ),
                if (showCaps) ...[
                  cap(begin!, LatoGlyph.moon),
                  cap(finish!, LatoGlyph.wake),
                ],
                SizedBox(
                  width: compact ? 182 : 154,
                  height: compact ? 182 : 136,
                  child: Center(
                    child: FittedBox(fit: BoxFit.scaleDown, child: center),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ClockPainter extends CustomPainter {
  const _ClockPainter(
    this.colors,
    this.face,
    this.begin,
    this.span,
    this.compact,
    this.fontFamily,
  );
  final ColorScheme colors;
  final Color face;
  final double? begin;
  final double span;
  final bool compact;
  final String? fontFamily;

  @override
  void paint(Canvas canvas, Size size) {
    final origin = size.center(Offset.zero);
    final ink = colors.onSurfaceVariant;
    final dark = colors.brightness == Brightness.dark;
    final paint = Paint();
    if (!compact) {
      final rim = Path()..addOval(Rect.fromCircle(center: origin, radius: 152));
      canvas.drawShadow(
        rim,
        dark ? Colors.black38 : const Color(0x30271E5A),
        7,
        false,
      );
      canvas.drawPath(rim, paint..color = face);
    }

    final track = Rect.fromCircle(
      center: origin,
      radius: LatoClockFace._trackRadius(compact),
    );
    paint
      ..style = PaintingStyle.stroke
      ..strokeWidth = compact ? 2 : 25
      ..color = Color.lerp(face, colors.primary, compact ? .23 : .12)!;
    canvas.drawOval(track, paint);
    if (span > 0) {
      paint
        ..shader = SweepGradient(
          transform: GradientRotation(begin!),
          endAngle: span,
          colors: [
            dark ? const Color(0xFF9583FF) : const Color(0xFF5940AE),
            dark ? const Color(0xFFAD9AF8) : const Color(0xFF876ED7),
            const Color(0xFFC19BDB),
            const Color(0xFFFFBA9D),
          ],
          stops: const [0, .5, .83, 1],
        ).createShader(track)
        ..strokeCap = span > 2 * math.pi - .2
            ? StrokeCap.butt
            : StrokeCap.round;
      canvas.drawArc(track, begin!, span, false, paint);
      if (!compact) {
        paint
          ..shader = null
          ..color = Colors.white.withValues(alpha: .33)
          ..strokeWidth = 1.2;
        canvas.drawArc(track.inflate(9.5), begin!, span, false, paint);
      }
    }

    paint.shader = null;
    final numberRadius = compact ? 111.0 : 89.0;
    if (compact) {
      paint
        ..style = PaintingStyle.fill
        ..color = ink.withValues(alpha: .45);
      for (var i = 0; i < 12; i++) {
        if (i % 3 == 0) continue;
        final offset = Offset.fromDirection(i * math.pi / 6, numberRadius);
        canvas.drawCircle(origin + offset, 1.9, paint);
      }
    } else {
      canvas.save();
      canvas.translate(origin.dx, origin.dy);
      for (var i = 0; i < 60; i++) {
        final hour = i % 5 == 0;
        paint
          ..strokeCap = StrokeCap.round
          ..strokeWidth = hour ? 2.25 : 1.15
          ..color = ink.withValues(alpha: hour ? .88 : .38);
        canvas.drawLine(
          const Offset(0, -112),
          Offset(0, hour ? -102 : -108),
          paint,
        );
        canvas.rotate(math.pi / 30);
      }
      canvas.restore();
    }
    for (final hour in [12, 3, 6, 9]) {
      final text = TextPainter(
        text: TextSpan(
          text: '$hour',
          style: TextStyle(
            fontFamily: fontFamily,
            fontFeatures: const [FontFeature.tabularFigures()],
            fontSize: 14,
            fontWeight: compact ? FontWeight.w500 : FontWeight.w600,
            color: ink,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final angle = hour * math.pi / 6 - math.pi / 2;
      text.paint(
        canvas,
        origin +
            Offset.fromDirection(angle, numberRadius) -
            Offset(text.width / 2, text.height / 2),
      );
      text.dispose();
    }
  }

  @override
  bool shouldRepaint(_ClockPainter old) =>
      colors != old.colors ||
      fontFamily != old.fontFamily ||
      compact != old.compact ||
      face != old.face ||
      begin != old.begin ||
      span != old.span;
}
