import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../domain/models/astronomy.dart';
import 'solar_horizon.dart';
import 'theme.dart';

/// Haute-horlogerie Maréographe (Lunar Tide) complication matching SolarHorizonWidget
/// in exact height and 3-column symmetry for a zero-jank 3D flip on the Hero Dial Card.
class TideHorizonWidget extends StatelessWidget {
  const TideHorizonWidget({
    super.key,
    required this.tide,
    required this.palette,
    required this.highLabel,
    required this.lowLabel,
    required this.cycleLabel,
  });

  final TideInfo tide;
  final MoserPalette palette;
  final String highLabel;
  final String lowLabel;
  final String cycleLabel;

  @override
  Widget build(BuildContext context) {
    final accent = palette.accent;
    final marineAccent = Color.lerp(const Color(0xFF38BDF8), accent, 0.55)!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 64,
          width: double.infinity,
          child: CustomPaint(
            painter: _TideHorizonPainter(
              tide: tide,
              accent: marineAccent,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Left: Next High Tide (or Tidal Force for inland cities)
            _TideEndpointColumn(
              isHigh: true,
              label: highLabel,
              valueText: tide.isCoastal ? tide.nextHighText : '${tide.tidalForcePercent}%',
              accent: marineAccent,
              alignment: CrossAxisAlignment.start,
            ),
            const Spacer(),
            // Center: Identical 34px Antique Moon Face linking lunar phase to tidal pull
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 34,
                  height: 34,
                  child: CustomPaint(
                    painter: AntiqueMoonFacePainter(
                      phase: tide.moonPhase,
                      accent: accent,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'TIDE',
                      style: TextStyle(
                        fontSize: 8.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.9,
                        color: MoserPalette.muted.withValues(alpha: 0.85),
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      cycleLabel,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.4,
                        color: MoserPalette.text,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Spacer(),
            // Right: Next Low Tide (or Tidal Trend for inland)
            _TideEndpointColumn(
              isHigh: false,
              label: lowLabel,
              valueText: tide.isCoastal ? tide.nextLowText : (tide.isRising ? '↗' : '↘'),
              accent: marineAccent,
              alignment: CrossAxisAlignment.end,
            ),
          ],
        ),
      ],
    );
  }
}

class _TideEndpointColumn extends StatelessWidget {
  const _TideEndpointColumn({
    required this.isHigh,
    required this.label,
    required this.valueText,
    required this.accent,
    required this.alignment,
  });

  final bool isHigh;
  final String label;
  final String valueText;
  final Color accent;
  final CrossAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    final icon = Icon(
      isHigh ? Icons.waves_rounded : Icons.water_rounded,
      size: 15,
      color: isHigh ? accent : MoserPalette.muted.withValues(alpha: 0.85),
    );
    final labelText = Text(
      label,
      style: TextStyle(
        fontSize: 8.5,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.8,
        color: MoserPalette.muted.withValues(alpha: 0.85),
      ),
    );
    return Column(
      crossAxisAlignment: alignment,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: isHigh
              ? [icon, const SizedBox(width: 5), labelText]
              : [labelText, const SizedBox(width: 5), icon],
        ),
        const SizedBox(height: 2),
        Text(
          valueText,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
            color: MoserPalette.text,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 14), // Matches optional golden-hour line height on Solar side
      ],
    );
  }
}

class _TideHorizonPainter extends CustomPainter {
  const _TideHorizonPainter({
    required this.tide,
    required this.accent,
  });

  final TideInfo tide;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    const padX = 16.0;
    const topY = 13.0;
    final botY = h - 13.0;
    final midY = (topY + botY) * 0.5;
    final spanX = math.max(1.0, w - padX * 2);
    final ampSpan = botY - topY;
    final centerX = padX + spanX * 0.5;

    // Mean sea-level dashed hairline (aligns visually with Solar horizon line)
    final dashPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.13)
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round;
    var dx = 0.0;
    while (dx < w) {
      canvas.drawLine(
        Offset(dx, midY),
        Offset(math.min(w, dx + 3.0), midY),
        dashPaint,
      );
      dx += 7.0;
    }

    // Whisper-soft center NOW meridian reference line
    canvas.drawLine(
      Offset(centerX, topY - 4),
      Offset(centerX, botY + 4),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.10)
        ..strokeWidth = 1.0,
    );

    final samples = tide.curve12h.length >= 3 ? tide.curve12h : tide.curve24h;
    if (samples.length < 3) return;

    final pts = List<Offset>.generate(samples.length, (i) {
      final frac = i / (samples.length - 1);
      final x = padX + spanX * frac;
      final y = botY - samples[i] * ampSpan;
      return Offset(x, y);
    });

    // Build a silky C1-continuous quadratic midpoint curve (zero staircase stepping)
    Path buildSmoothRange(int startIdx, int endIdx) {
      final p = Path()..moveTo(pts[startIdx].dx, pts[startIdx].dy);
      for (var i = startIdx + 1; i < endIdx; i++) {
        final mid = Offset(
          (pts[i].dx + pts[i + 1].dx) * 0.5,
          (pts[i].dy + pts[i + 1].dy) * 0.5,
        );
        p.quadraticBezierTo(pts[i].dx, pts[i].dy, mid.dx, mid.dy);
      }
      p.lineTo(pts[endIdx].dx, pts[endIdx].dy);
      return p;
    }

    final midIdx = samples.length ~/ 2;
    final pastWave = buildSmoothRange(0, midIdx);
    final futureWave = buildSmoothRange(midIdx, samples.length - 1);

    // Soft fill under past (left) and luminous marine fill under upcoming (right)
    final pastFill = Path.from(pastWave)
      ..lineTo(pts[midIdx].dx, h)
      ..lineTo(pts.first.dx, h)
      ..close();
    final futureFill = Path.from(futureWave)
      ..lineTo(pts.last.dx, h)
      ..lineTo(pts[midIdx].dx, h)
      ..close();

    canvas.drawPath(
      pastFill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            accent.withValues(alpha: tide.isCoastal ? 0.08 : 0.05),
            accent.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromLTRB(padX, topY, centerX, h)),
    );
    canvas.drawPath(
      futureFill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            accent.withValues(alpha: tide.isCoastal ? 0.28 : 0.14),
            accent.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromLTRB(centerX, topY, w - padX, h)),
    );

    // Past wave stroke (calm, subdued)
    canvas.drawPath(
      pastWave,
      Paint()
        ..color = accent.withValues(alpha: tide.isCoastal ? 0.34 : 0.24)
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );

    // Upcoming wave glow + crisp luminous stroke
    canvas.drawPath(
      futureWave,
      Paint()
        ..color = accent.withValues(alpha: tide.isCoastal ? 0.24 : 0.12)
        ..strokeWidth = 6.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
    canvas.drawPath(
      futureWave,
      Paint()
        ..color = accent.withValues(alpha: tide.isCoastal ? 0.96 : 0.62)
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );

    // Mark the single High (H) and Low (L) turning points within the 12h window
    if (tide.isCoastal) {
      for (var i = 3; i < samples.length - 3; i++) {
        final isPeak = samples[i] > samples[i - 1] && samples[i] >= samples[i + 1];
        final isTrough = samples[i] < samples[i - 1] && samples[i] <= samples[i + 1];
        if (!isPeak && !isTrough) continue;
        final pt = pts[i];
        if ((pt.dx - centerX).abs() < 22.0) continue;
        final isFuture = i >= midIdx;
        canvas.drawCircle(
          pt,
          2.6,
          Paint()
            ..color = isPeak
                ? MoserPalette.text.withValues(alpha: isFuture ? 0.90 : 0.42)
                : accent.withValues(alpha: isFuture ? 0.85 : 0.42),
        );
        final tp = TextPainter(
          text: TextSpan(
            text: isPeak ? 'H' : 'L',
            style: TextStyle(
              fontSize: 8.0,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.4,
              color: (isPeak ? MoserPalette.text : accent)
                  .withValues(alpha: isFuture ? 0.80 : 0.36),
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        final labelY = isPeak ? math.max(0.0, pt.dy - 12.5) : math.min(h - tp.height, pt.dy + 4.0);
        tp.paint(canvas, Offset(pt.dx - tp.width * 0.5, labelY));
      }
    }

    // Center NOW luminous marine pearl on the wave
    final curPt = pts[midIdx];
    canvas.drawCircle(
      curPt,
      16.0,
      Paint()
        ..shader = RadialGradient(
          colors: [accent.withValues(alpha: 0.56), accent.withValues(alpha: 0.0)],
        ).createShader(Rect.fromCircle(center: curPt, radius: 16.0)),
    );
    canvas.drawCircle(curPt, 5.2, Paint()..color = MoserPalette.text);
    canvas.drawCircle(
      curPt,
      5.2,
      Paint()
        ..color = accent
        ..strokeWidth = 1.8
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _TideHorizonPainter oldDelegate) =>
      oldDelegate.tide.currentDayProgress != tide.currentDayProgress ||
      oldDelegate.tide.normalizedLevel != tide.normalizedLevel ||
      oldDelegate.tide.locationName != tide.locationName ||
      oldDelegate.tide.isCoastal != tide.isCoastal ||
      oldDelegate.accent != accent;
}
