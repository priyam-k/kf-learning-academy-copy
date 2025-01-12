import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import '../../../main.dart';
import '../../models/lesson.dart';

const dobRegex = r'^[1,2][9,0][0-9]{2}$';
const phoneRegex = r'^[6-9]{1}[0-9]{4}-[0-9]{5}$';
const registrationRegex = r'^[0-9]{4}-[0-9]{4}$';
const maxGroups = 100;

String toCamelCase(String input) {
  if (input.isEmpty) return input;

  List<String> words = input.split(RegExp(r'[\s_]+'));
  for (int i = 0; i < words.length; i++) {
    words[i] = words[i][0].toUpperCase() + words[i].substring(1).toLowerCase();
  }

  return words.join(' ');
}

const _durations = [5, 10, 15, 20, 25, 30, 45, 60, 90, 120, 180];
var durationsList = _durations.map((e) => '$e minutes').toList();

class TranslateMap {
  static Map<String, String> englishToBangla = {
    'Yes': 'হ্যাঁ',
    'No': 'না',
  };

  static String preferredLanguage = 'en';

  static setLanguage(BuildContext widgetContext, String language) {
    preferredLanguage = language;
    final localeModel = Provider.of<LocaleModel>(widgetContext, listen: false);
    localeModel.setLocale(Locale(language));
  }

  static getLanguage() {
    return preferredLanguage;
  }

  static String lookupEnum(String englishString) {
    if (preferredLanguage == 'en') return englishString;
    return englishToBangla[englishString] ?? englishString;
  }

  static String lookupValue(dynamic value) {
    if (value == null) return '';
    if (value is String) return lookupEnum(value);
    if (value is bool) return value ? 'Yes/হ্যাঁ' : 'No/না';
    return value.toString();
  }

  static String displayList(dynamic context, List<dynamic> list) {
    if (list.isEmpty) return '';
    return list.map((e) => lookupValue(e)).join(', ');
  }
}
