// lib/utils/constants.dart
import 'package:flutter/material.dart';

// ── RuneMatch palette: torchlit stone hall + amber-glowing runes ────────
const Color kBg          = Color(0xFF15100A);
const Color kSurface     = Color(0xFF241B10);
const Color kBorder      = Color(0xFF4A3A22);
const Color kAccent      = Color(0xFFFFC94D); // rune amber
const Color kStone       = Color(0xFF35291A);
const Color kStoneEdge   = Color(0xFF584427);
const Color kStoneBack   = Color(0xFF2A2014);
const Color kRuneGlow    = Color(0xFFFFC94D);
const Color kMatched     = Color(0xFF7FD98A); // moss-green seal
const Color kTextPrimary = Color(0xFFF6ECDA);
const Color kTextDim     = Color(0xFFB29A72);

const Color kStarOn  = Color(0xFFFFD54F);
const Color kStarOff = Color(0xFF3A2D1A);

const Color kEasyColor   = Color(0xFF7FD98A);
const Color kMediumColor = Color(0xFFFFC94D);
const Color kHardColor   = Color(0xFFFF7043);

const int kTotalLevels = 150;

TextStyle techno(double size,
        {Color color = kTextPrimary,
        FontWeight weight = FontWeight.bold,
        double letterSpacing = 1.5}) =>
    TextStyle(
        fontSize: size,
        color: color,
        fontWeight: weight,
        letterSpacing: letterSpacing);
