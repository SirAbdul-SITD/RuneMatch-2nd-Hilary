// lib/game/runes.dart
import 'dart:ui';

/// 16 Elder Futhark runes encoded as line segments in a unit square
/// (x right, y down). Drawn with a CustomPainter for crisp carved strokes.
class Rune {
  final String name;
  final List<List<Offset>> strokes; // each stroke = polyline
  const Rune(this.name, this.strokes);
}

const List<Rune> kRunes = [
  Rune('FEHU', [
    [Offset(0.35, 0.10), Offset(0.35, 0.90)],
    [Offset(0.35, 0.22), Offset(0.70, 0.10)],
    [Offset(0.35, 0.46), Offset(0.70, 0.34)],
  ]),
  Rune('URUZ', [
    [Offset(0.30, 0.90), Offset(0.30, 0.18), Offset(0.68, 0.34), Offset(0.68, 0.90)],
  ]),
  Rune('THURISAZ', [
    [Offset(0.35, 0.10), Offset(0.35, 0.90)],
    [Offset(0.35, 0.30), Offset(0.68, 0.46), Offset(0.35, 0.62)],
  ]),
  Rune('ANSUZ', [
    [Offset(0.35, 0.10), Offset(0.35, 0.90)],
    [Offset(0.35, 0.16), Offset(0.70, 0.34)],
    [Offset(0.35, 0.40), Offset(0.70, 0.58)],
  ]),
  Rune('RAIDHO', [
    [Offset(0.34, 0.10), Offset(0.34, 0.90)],
    [Offset(0.34, 0.10), Offset(0.66, 0.26), Offset(0.34, 0.46), Offset(0.66, 0.90)],
  ]),
  Rune('KENAZ', [
    [Offset(0.62, 0.14), Offset(0.34, 0.50), Offset(0.62, 0.86)],
  ]),
  Rune('GEBO', [
    [Offset(0.28, 0.22), Offset(0.72, 0.78)],
    [Offset(0.72, 0.22), Offset(0.28, 0.78)],
  ]),
  Rune('WUNJO', [
    [Offset(0.36, 0.10), Offset(0.36, 0.90)],
    [Offset(0.36, 0.10), Offset(0.66, 0.26), Offset(0.36, 0.44)],
  ]),
  Rune('HAGALAZ', [
    [Offset(0.32, 0.10), Offset(0.32, 0.90)],
    [Offset(0.68, 0.10), Offset(0.68, 0.90)],
    [Offset(0.32, 0.36), Offset(0.68, 0.58)],
  ]),
  Rune('NAUTHIZ', [
    [Offset(0.50, 0.08), Offset(0.50, 0.92)],
    [Offset(0.32, 0.56), Offset(0.68, 0.36)],
  ]),
  Rune('ISA', [
    [Offset(0.50, 0.08), Offset(0.50, 0.92)],
  ]),
  Rune('JERA', [
    [Offset(0.40, 0.14), Offset(0.62, 0.30), Offset(0.40, 0.46)],
    [Offset(0.60, 0.54), Offset(0.38, 0.70), Offset(0.60, 0.86)],
  ]),
  Rune('EIHWAZ', [
    [Offset(0.50, 0.10), Offset(0.50, 0.90)],
    [Offset(0.50, 0.10), Offset(0.68, 0.22)],
    [Offset(0.50, 0.90), Offset(0.32, 0.78)],
  ]),
  Rune('ALGIZ', [
    [Offset(0.50, 0.20), Offset(0.50, 0.90)],
    [Offset(0.50, 0.44), Offset(0.30, 0.16)],
    [Offset(0.50, 0.44), Offset(0.70, 0.16)],
  ]),
  Rune('SOWILO', [
    [Offset(0.62, 0.10), Offset(0.38, 0.38), Offset(0.62, 0.58), Offset(0.38, 0.88)],
  ]),
  Rune('TIWAZ', [
    [Offset(0.50, 0.10), Offset(0.50, 0.90)],
    [Offset(0.30, 0.30), Offset(0.50, 0.10), Offset(0.70, 0.30)],
  ]),
];
