// lib/game/game_state.dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'runes.dart';
import '../utils/preferences.dart';
import '../utils/audio_manager.dart';

class StoneCard {
  final int runeIndex;
  bool faceUp = false;
  bool matched = false;
  StoneCard(this.runeIndex);
}

class GameState extends ChangeNotifier {
  int currentLevelIndex = 0;
  late int cols;
  late int rows;
  late String difficulty;
  late int parAttempts;
  late List<StoneCard> cards;
  int attempts = 0; // pairs of flips
  int? firstPick;
  bool locked = false; // during mismatch flip-back
  bool isComplete = false;
  int stars = 0;
  bool initialized = false;

  int get pairCount => cards.length ~/ 2;
  int get matchedPairs => cards.where((c) => c.matched).length ~/ 2;

  void loadLevel(int index) {
    currentLevelIndex = index;
    int pairs;
    if (index < 50) {
      cols = 3;
      rows = 4;
      pairs = 6;
      difficulty = 'Easy';
    } else if (index < 100) {
      cols = 4;
      rows = 4;
      pairs = 8;
      difficulty = 'Medium';
    } else {
      cols = 4;
      rows = 5;
      pairs = 10;
      difficulty = 'Hard';
    }
    parAttempts = (pairs * 1.9).round();

    final rng = Random(index * 7919 + index * 41 + 29);
    final runeIds = List.generate(kRunes.length, (i) => i)..shuffle(rng);
    final chosen = runeIds.take(pairs).toList();
    cards = [
      for (final r in chosen) ...[StoneCard(r), StoneCard(r)]
    ]..shuffle(rng);

    attempts = 0;
    firstPick = null;
    locked = false;
    isComplete = false;
    stars = 0;
    initialized = true;
    notifyListeners();
  }

  void tapCard(int i) {
    if (isComplete || locked) return;
    final c = cards[i];
    if (c.faceUp || c.matched) return;

    c.faceUp = true;
    AudioManager.instance.playFlip();

    if (firstPick == null) {
      firstPick = i;
      notifyListeners();
      return;
    }

    final a = cards[firstPick!];
    final b = c;
    attempts++;
    firstPick = null;

    if (a.runeIndex == b.runeIndex) {
      a.matched = true;
      b.matched = true;
      AudioManager.instance.playMatch();
      if (cards.every((x) => x.matched)) {
        isComplete = true;
        stars = _calcStars();
        AudioManager.instance.playComplete();
        Preferences.instance.saveLevelResult(currentLevelIndex, stars);
      }
      notifyListeners();
    } else {
      locked = true;
      notifyListeners();
      Future.delayed(const Duration(milliseconds: 750), () {
        a.faceUp = false;
        b.faceUp = false;
        locked = false;
        notifyListeners();
      });
    }
  }

  int _calcStars() {
    if (attempts <= parAttempts) return 3;
    if (attempts <= (parAttempts * 1.5).round()) return 2;
    return 1;
  }

  void restartLevel() => loadLevel(currentLevelIndex);

  void nextLevel() {
    if (currentLevelIndex < 149) loadLevel(currentLevelIndex + 1);
  }
}
