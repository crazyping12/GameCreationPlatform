/// Game Creation Platform
/// Application colour palette and design tokens.
library;

import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// Brand palette
// ---------------------------------------------------------------------------

/// Primary purple — main interactive colour.
const kColorPrimary = Color(0xFF6C5CE7);

/// Primary purple — lighter tint for hover / pressed states.
const kColorPrimaryLight = Color(0xFF8B7DF0);

/// Primary purple — darker shade for emphasis.
const kColorPrimaryDark = Color(0xFF5A4BD1);

/// Warm coral — used for celebrations, achievements, and accents.
const kColorAccent = Color(0xFFFF7675);

/// Soft gold — used for XP, stars, and rewards.
const kColorGold = Color(0xFFFDCB6E);

/// Companion green — Companion speech and guidance hints.
const kColorCompanion = Color(0xFF00CEC9);

/// Success green.
const kColorSuccess = Color(0xFF00B894);

/// Warning amber.
const kColorWarning = Color(0xFFFDCB6E);

/// Error red.
const kColorError = Color(0xFFE17055);

// ---------------------------------------------------------------------------
// Surface palette (dark background throughout)
// ---------------------------------------------------------------------------

/// Page / scaffold background — deepest layer.
const kColorBackground = Color(0xFF12101F);

/// Card surface — one level above background.
const kColorSurface = Color(0xFF1E1B33);

/// Elevated card — two levels above background.
const kColorSurfaceElevated = Color(0xFF2A2645);

/// Border / divider colour.
const kColorBorder = Color(0xFF3D3861);

// ---------------------------------------------------------------------------
// Text palette
// ---------------------------------------------------------------------------

const kColorTextPrimary = Color(0xFFF5F3FF);
const kColorTextSecondary = Color(0xFFBDB8E8);
const kColorTextMuted = Color(0xFF7B75A9);

// ---------------------------------------------------------------------------
// Spacing tokens
// ---------------------------------------------------------------------------

const kSpaceXS = 4.0;
const kSpaceSM = 8.0;
const kSpaceMD = 16.0;
const kSpaceLG = 24.0;
const kSpaceXL = 32.0;
const kSpace2XL = 48.0;
const kSpace3XL = 64.0;

// ---------------------------------------------------------------------------
// Border radius tokens
// ---------------------------------------------------------------------------

const kRadiusSM = 8.0;
const kRadiusMD = 12.0;
const kRadiusLG = 16.0;
const kRadiusXL = 24.0;
const kRadiusFull = 999.0;

// ---------------------------------------------------------------------------
// Elevation / shadow tokens
// ---------------------------------------------------------------------------

List<BoxShadow> kShadowSM = [
  BoxShadow(
    color: Colors.black.withValues(alpha: 0.25),
    blurRadius: 8,
    offset: const Offset(0, 2),
  ),
];

List<BoxShadow> kShadowMD = [
  BoxShadow(
    color: Colors.black.withValues(alpha: 0.35),
    blurRadius: 16,
    offset: const Offset(0, 4),
  ),
];

List<BoxShadow> kShadowGlow = [
  BoxShadow(
    color: kColorPrimary.withValues(alpha: 0.4),
    blurRadius: 24,
    offset: const Offset(0, 0),
  ),
];
