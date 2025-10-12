import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../utils/enums/font_size.dart';
import '../../../utils/language/language.dart';

import '../../widgets/responsive/responsive_builder.dart';
import '../../widgets/responsive/responsive_scaffold.dart';
import '../../widgets/responsive/responsive_text.dart';


import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../utils/enums/font_size.dart';
import '../../../utils/language/language.dart';
import '../../widgets/responsive/responsive_builder.dart';
import '../../widgets/responsive/responsive_scaffold.dart';
import '../../widgets/responsive/responsive_text.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late String _selectedLanguage;

  final List<Map<String, String>> _languages = [
    {'code': 'en', 'name': 'English'},
    {'code': 'ar', 'name': 'العربية'},
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _selectedLanguage = context.locale.languageCode;
  }

  void _handleLanguageChange(String newLanguageCode) {
    setState(() {
      _selectedLanguage = newLanguageCode;
    });
    context.setLocale(Locale(newLanguageCode));
  }

  @override
  Widget build(BuildContext context) {
    Locale myLocal = Localizations.localeOf(context);
    return ResponsivePageScaffold(
      title: T('hello'),

      body: ResponsiveBuilder(
        builder: (context, width, deviceType) {
          return Center(
            child: Column(
              children: [
                ListTile(
                  // style: ListTileStyle.list,
                  enabled: true,
                  onTap: (){
                    setState(() {
                      showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: Text(T("language")),
                              actions: <Widget>[
                                TextButton(
                                  style: TextButton.styleFrom(
                                    textStyle:
                                    Theme.of(context).textTheme.labelLarge,
                                  ),
                                  child: Text(T("ar")),
                                  onPressed: () {
                                    setState(() {
                                      context.setLocale(const Locale('ar'));
                                      _restartApp(context);
                                    });
                                  },
                                ),
                                TextButton(
                                  style: TextButton.styleFrom(
                                    textStyle:
                                    Theme.of(context).textTheme.labelLarge,
                                  ),
                                  child: Text(T("en")),
                                  onPressed: () {
                                    setState(() {
                                      context.setLocale(const Locale('en'));
                                    });
                                  },
                                ),
                              ],
                            );
                          });
                    });
                  },
                  splashColor: Colors.red,
                  textColor: Colors.green,
                  title:  Text(T('language')),
                  trailing: IconButton(
                    onPressed: () {},
                    icon: Icon(
                        myLocal.languageCode == ' en'
                            ? Icons.arrow_back_ios_outlined
                            : Icons.arrow_forward_ios,
                        color: Colors.black),
                  ),
                  leading: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {},
                    icon: Icon(Icons.language_sharp, color: Colors.black, size: 25),
                  ),
                ),
                ResponsiveText(
                  T('hello'),
                  fontSize: FontSize.xxl,
                  fontWeight: FontWeight.bold,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
  void _restartApp(BuildContext context) {
    Navigator.of(context).pop(); // Close the dialog
    Navigator.of(context)
        .pushNamedAndRemoveUntil('/', (Route<dynamic> route) => false);
  }
}
// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   final List<Map<String, String>> _languages = [
//     {'code': 'en', 'name': 'English'},
//     {'code': 'ar', 'name': 'Arabic'},
//
//   ];
//   void _handleLanguageChange(
//       BuildContext context, String newLanguageCode) async {
//     Locale parseLocale(String code) {
//       if (code.contains('-')) {
//         final parts = code.split('-');
//         return Locale(parts[0], parts[1].toUpperCase());
//       } else {
//         return Locale(code);
//       }
//     }
//
//     final locale = parseLocale(newLanguageCode);
//     try {
//       if (!context.supportedLocales.contains(locale)) {
//         throw Exception('Locale $locale is not supported');
//       }
//       await context.setLocale(locale);
//       if (mounted) {
//         SnackBar(content: Text(T("LanguageChanged"))
//         );
//       }
//       Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
//     } catch (e) {
//       if (mounted) {
//         SnackBar(content: Text('data'),
//
//
//
//         );
//       }
//
//     }
//   }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return ResponsivePageScaffold(
//       title: T('hello'),
//       actions: [
//         Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Row(
//             children: [
//               ResponsiveText(
//                T('hello'),
//                 fontSize: FontSize.md,
//               ),
//               ElevatedButton(onPressed: (){
//
//                 setState(() {
//                   _handleLanguageChange(context,'ar' ?? 'en');
//                 });
//               }, child: Text('Change'))
//
//             ],
//           ),
//         ),
//       ],
//       body: ResponsiveBuilder(
//         builder: (context, width, deviceType) {
//           return Center(
//             child: ResponsiveText(
//               T('hello'),
//               fontSize: FontSize.xxl,
//               fontWeight: FontWeight.bold,
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//