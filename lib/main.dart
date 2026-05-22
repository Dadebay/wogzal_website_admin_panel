//flutter build web --release --base-href /wagon/ --web-renderer html
import 'dart:convert';

import 'package:sanly_sahypa/app/core/routes/app_pages.dart';
import 'package:sanly_sahypa/app/core/routes/app_routes.dart';
import 'package:sanly_sahypa/app/product/constants/theme_contants.dart';
import 'package:sanly_sahypa/app/product/init/app_start_init.dart';
import 'package:sanly_sahypa/app/product/init/packages.dart';
import 'package:sanly_sahypa/app/product/init/translations.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppStartInit.init();
  initializeDateFormatting('en');
  initializeDateFormatting('tk');
  initializeDateFormatting('tr');
  initializeDateFormatting('ru');

  final en = Map<String, String>.from(json.decode(await rootBundle.loadString('assets/translations/en.json')));
  final tk = Map<String, String>.from(json.decode(await rootBundle.loadString('assets/translations/tk.json')));
  final tr = Map<String, String>.from(json.decode(await rootBundle.loadString('assets/translations/tr.json')));
  final ru = Map<String, String>.from(json.decode(await rootBundle.loadString('assets/translations/ru.json')));

  final allTranslations = {
    'en_US': en,
    'tk_TM': tk,
    'tr_TR': tr,
    'ru_RU': ru,
  };

  runApp(_MyApp(translations: MyTranslations(allTranslations: allTranslations)));
}

class _MyApp extends StatelessWidget {
  _MyApp({super.key, required this.translations});
  final MyTranslations translations;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wogzal — Demirýollary',
      theme: AppThemes.lightTheme,
      fallbackLocale: const Locale('tk', 'TM'),
      locale: const Locale('tk', 'TM'),
      translations: translations,
      defaultTransition: Transition.fadeIn,
      initialRoute: AppRoutes.website,
      getPages: AppPages.routes,
    );
  }
}
