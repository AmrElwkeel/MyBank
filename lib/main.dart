import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:my_bank/src/my_app.dart';
import 'package:my_bank/src/utils/language/language.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(EasyLocalization(
      path: "assets/language",
      saveLocale: true,
      supportedLocales: Languages.supportedLocales,
      fallbackLocale: const Locale('en'),
      useOnlyLangCode: false,
      child: MyApp()));

}
//
// lib/
// ├── app/
// │   ├── core/
// │   │   ├── error/
// │   │   │   └── failures.dart
// │   │   ├── usecases/
// │   │   │   └── usecase.dart
// │   │   └── core.dart
// │   ├── data/
// │   │   ├── datasources/
// │   │   │   └── user_remote_data_source.dart
// │   │   ├── models/
// │   │   │   └── user_model.dart
// │   │   ├── repositories/
// │   │   │   └── user_repository_impl.dart
// │   ├── domain/
// │   │   ├── entities/
// │   │   │   └── user.dart
// │   │   ├── repositories/
// │   │   │   └── user_repository.dart
// │   │   ├── usecases/
// │   │   │   └── get_user.dart
// │   ├── presentation/
// │   │   ├── bloc/
// │   │   │   ├── user_bloc.dart
// │   │   │   ├── user_event.dart
// │   │   │   └── user_state.dart
// │   │   ├── pages/
// │   │   │   └── user_page.dart
// ├── main.dart



