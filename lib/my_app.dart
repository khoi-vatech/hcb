import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:hcb/core/services/app_apis.dart';
import 'package:hcb/core/services/app_repos.dart';
import 'package:hcb/core/services/app_services.dart';
import 'package:hcb/language/language.dart';
import 'package:hcb/utils/app_route.dart';

Future<void> runMyApp() async {
  EasyLoading.instance
    ..maskType = EasyLoadingMaskType.custom
    ..maskColor = Colors.black.withOpacity(0.5)
    ..backgroundColor = Colors.black.withOpacity(0.5)
    ..indicatorColor = Colors.white;
// Set landscape orientation
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);
  await AppServices.init();
  await AppApis.init();
  await AppRepos.init();
  runApp(
    GetMaterialApp(
      title: 'Flutter Demo',
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('vi', 'VN'),
      ],
      locale: const Locale('vi', 'VN'),
      defaultTransition: Transition.cupertino,
      initialRoute: RoutesName.login,
      getPages: AppRoute.mainRoute,
      translations: Language(),
      builder: EasyLoading.init(),
    ),
  );
}
