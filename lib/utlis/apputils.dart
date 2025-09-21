import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:yoga_meditation_app/l10n/app_localizations.dart';

class AppUtils {
  // Private constructor
  AppUtils._privateConstructor();

  factory AppUtils() {
    return _instance;
  }

  // The single instance of the class
  static final AppUtils _instance = AppUtils._privateConstructor();

  // Public getter to access the singleton instance
  static AppUtils get instance => _instance;

  static late AppLocalizations _localizations;

  ValueChanged<bool>? onToggleLanguage;

  // Call this once with BuildContext (automatically from the top-level widget)
  static void initLocalization(BuildContext context) {
    _localizations = AppLocalizations.of(context)!;
  }

  AppLocalizations getLocalizationString() {
    return _localizations;
  }

  bool isTamillanguage = true;

  Box getHiveBox() {
    return Hive.box('yogabox');
  }

  void setLanguageChangeToggle(ValueChanged<bool> onToggleLanguage) {
    this.onToggleLanguage = onToggleLanguage;
  }
}
