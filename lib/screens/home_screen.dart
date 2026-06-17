// lib/screens/home_screen.dart
import 'dart:math';
import 'package:flutter/material.dart';
import '../game/stone_painter.dart';
import '../utils/constants.dart';
import '../utils/preferences.dart';
import 'level_select_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 6))
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final completed = Preferences.instance.getCompletedCount();
    final totalStars = Preferences.instance.getTotalStars();

    return Scaffold(
      backgroundColor: kBg,
      body: Stack(children: [
        AnimatedBuilder(
          animation: _ctrl,
          builder: (_, __) => CustomPaint(
            size: MediaQuery.of(context).size,
            painter: _TorchPainter(_ctrl.value),
          ),
        ),
        SafeArea(
          child: Column(children: [
            const Spacer(flex: 2),
            // three stones, middle one cycles runes
            AnimatedBuilder(
              animation: _ctrl,
              builder: (_, __) {
                final runeIdx = ((_ctrl.value * 4) % 16).floor();
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _stone(56, faceUp: false),
                    const SizedBox(width: 14),
                    _stone(70, faceUp: true, rune: runeIdx),
                    const SizedBox(width: 14),
                    _stone(56, faceUp: false),
                  ],
                );
              },
            ),
            const SizedBox(height: 20),
            Text('RUNEMATCH',
                style: techno(40,
                    color: kAccent, weight: FontWeight.w900, letterSpacing: 7)),
            const SizedBox(height: 8),
            Text('FLIP  ·  REMEMBER  ·  PAIR THE RUNES',
                style: techno(11, color: kTextDim, letterSpacing: 4)),
            const SizedBox(height: 28),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              _chip(Icons.check_circle_outline, '$completed / $kTotalLevels',
                  kEasyColor),
              const SizedBox(width: 14),
              _chip(Icons.star, '$totalStars', kStarOn),
            ]),
            const Spacer(flex: 3),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 52),
              child: Column(children: [
                _btn('PLAY', Icons.play_arrow_rounded, true, () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const LevelSelectScreen()));
                }),
                const SizedBox(height: 14),
                _btn('SETTINGS', Icons.tune_rounded, false, () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const SettingsScreen()));
                }),
              ]),
            ),
            const SizedBox(height: 56),
          ]),
        ),
      ]),
    );
  }

  Widget _stone(double s, {required bool faceUp, int rune = 0}) => SizedBox(
        width: s,
        height: s * 1.25,
        child: CustomPaint(
          painter:
              StonePainter(runeIndex: rune, faceUp: faceUp, matched: false),
        ),
      );

  Widget _chip(IconData icon, String label, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: kSurface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: kBorder),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 6),
          Text(label, style: techno(13)),
        ]),
      );

  Widget _btn(String label, IconData icon, bool primary, VoidCallback onTap) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            gradient: primary
                ? const LinearGradient(
                    colors: [Color(0xFFB8841B), Color(0xFFE0A92E)])
                : null,
            color: primary ? null : kSurface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: primary ? kAccent.withOpacity(0.7) : kBorder,
                width: primary ? 1.5 : 1),
            boxShadow: primary
                ? [BoxShadow(color: kAccent.withOpacity(0.3), blurRadius: 22)]
                : null,
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, color: primary ? kBg : kTextDim, size: 20),
            const SizedBox(width: 10),
            Text(label,
                style: techno(15,
                    color: primary ? kBg : kTextDim, letterSpacing: 3)),
          ]),
        ),
      );
}

/// Flickering torchlight vignettes in the corners
class _TorchPainter extends CustomPainter {
  final double t;
  _TorchPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final flicker =
        0.85 + 0.15 * sin(t * 2 * pi * 7) * sin(t * 2 * pi * 3.3);
    for (final corner in [
      Offset(0, size.height * 0.18),
      Offset(size.width, size.height * 0.18),
    ]) {
      canvas.drawCircle(
          corner,
          size.width * 0.45 * flicker,
          Paint()
            ..shader = RadialGradient(colors: [
              kAccent.withOpacity(0.10 * flicker),
              kAccent.withOpacity(0),
            ]).createShader(Rect.fromCircle(
                center: corner, radius: size.width * 0.45)));
    }
    // faint stone seams
    final sp = Paint()..color = kBorder.withOpacity(0.25);
    for (double y = 80; y < size.height; y += 110) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), sp..strokeWidth = 1);
    }
  }

  @override
  bool shouldRepaint(_TorchPainter o) => o.t != t;
}
