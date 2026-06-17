// lib/game/stone_painter.dart
import 'package:flutter/material.dart';
import 'runes.dart';
import '../utils/constants.dart';

/// Paints one rune stone: weathered slate back, or carved glowing rune.
class StonePainter extends CustomPainter {
  final int runeIndex;
  final bool faceUp;
  final bool matched;

  StonePainter(
      {required this.runeIndex, required this.faceUp, required this.matched});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rr = RRect.fromRectAndRadius(
        rect.deflate(2), Radius.circular(size.width * 0.14));

    if (!faceUp && !matched) {
      // stone back: dark slate with chiselled border + knot dot
      canvas.drawRRect(rr, Paint()..color = kStoneBack);
      canvas.drawRRect(
          rr,
          Paint()
            ..color = kStoneEdge
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2);
      canvas.drawRRect(
          rr.deflate(size.width * 0.10),
          Paint()
            ..color = kStoneEdge.withOpacity(0.5)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.4);
      canvas.drawCircle(rect.center, size.width * 0.05,
          Paint()..color = kStoneEdge.withOpacity(0.8));
      return;
    }

    // face: lighter stone
    canvas.drawRRect(rr, Paint()..color = kStone);
    final edge = matched ? kMatched : kAccent;
    canvas.drawRRect(
        rr,
        Paint()
          ..color = edge.withOpacity(matched ? 0.9 : 0.8)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2);
    if (matched) {
      canvas.drawRRect(
          rr,
          Paint()
            ..color = kMatched.withOpacity(0.25)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 7
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5));
    }

    // carved rune strokes with glow
    final rune = kRunes[runeIndex % kRunes.length];
    final glowColor = matched ? kMatched : kRuneGlow;
    for (final pass in [0, 1]) {
      final p = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      if (pass == 0) {
        p
          ..color = glowColor.withOpacity(0.5)
          ..strokeWidth = size.width * 0.12
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
      } else {
        p
          ..color = glowColor
          ..strokeWidth = size.width * 0.065;
      }
      for (final stroke in rune.strokes) {
        final path = Path()
          ..moveTo(stroke.first.dx * size.width, stroke.first.dy * size.height);
        for (int i = 1; i < stroke.length; i++) {
          path.lineTo(stroke[i].dx * size.width, stroke[i].dy * size.height);
        }
        canvas.drawPath(path, p);
      }
    }
  }

  @override
  bool shouldRepaint(StonePainter old) =>
      old.faceUp != faceUp ||
      old.matched != matched ||
      old.runeIndex != runeIndex;
}
