import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class Languages extends StatelessWidget {
  static Map<String, String> langNames = {'en': 'English', 'ar': 'Arabic'};

  static List<Locale> supportedLocales = [
    const Locale('en'),
    const Locale('ar'),
  ];

  const Languages({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

String T(
  String s, [
  String? type,
  Map<String, String>? namedArgs,
  List<String>? args,
]) {
  if (s.trim() == "") {
    return s;
  }

  if (type == "number") {
    s.split('');
    List nos = s.codeUnits.map((unit) {
      return String.fromCharCode(unit);
    }).toList();

    String result = "";
    nos.forEach((n) {
      if (n.toString() == " " || n.toString() == "+") {
        result += n.toString();
      } else {
        result += T("number." + n.toString() + "");
      }
    });

    return result;
  }

  return s.tr(namedArgs: namedArgs, args: args).toString();
}
