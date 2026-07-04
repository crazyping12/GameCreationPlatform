/// Game Creation Platform
/// Localisation configuration.
///
/// V1 ships in English only. This file establishes the architecture so that
/// additional languages can be added in future versions without structural changes.
library;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

/// The set of locales supported in Version 1.
const kSupportedLocales = [
  Locale('en'), // English — V1 only
];

/// The default locale when no match is found.
const kDefaultLocale = Locale('en');

/// Standard Flutter localisation delegates required by the framework.
const kLocalizationDelegates = [
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];

/// Resolves a requested locale against the supported list.
Locale localeResolutionCallback(Locale? locale, Iterable<Locale> supported) {
  if (locale == null) return kDefaultLocale;
  for (final supported in kSupportedLocales) {
    if (supported.languageCode == locale.languageCode) return supported;
  }
  return kDefaultLocale;
}
