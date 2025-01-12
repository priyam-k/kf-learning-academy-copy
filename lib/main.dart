import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:stacked_services/stacked_services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import './app/app.router.dart';
import './app/app.locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupLocator();
  runApp(
    ChangeNotifierProvider(
      create: (context) => LocaleModel(),
      child: const MainApp(),
    ),
  );
}

const appThemeBackgroundColor = Color.fromRGBO(33, 150, 243, 1);

class LocaleModel extends ChangeNotifier {
  final supportedLocales = {
    'en': 'English',
    'bn': 'বাংলা',
    'hi': 'हिन्दी',
  };

  static Locale? _locale = const Locale('en');

  Locale? get locale => _locale;

  void setLocale(Locale locale) {
    _locale = locale;
    notifyListeners();
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeModel = Provider.of<LocaleModel>(context);
    return MaterialApp(
      title: "স্বাস্থ্য সংগিনী",
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        fontFamily: 'Roboto',
        iconTheme: const IconThemeData(color: Colors.white),
        colorSchemeSeed: const Color.fromRGBO(194, 88, 243, 0.22),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: appThemeBackgroundColor,
          surfaceTintColor: Colors.white,
          elevation: 10,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: appThemeBackgroundColor,
          foregroundColor: Colors.white,
          elevation: 10,
          centerTitle: true,
        ),
        drawerTheme: const DrawerThemeData(
          elevation: 10,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: const Color.fromRGBO(41, 245, 54, 0.576),
      ),
      themeMode: ThemeMode.light,
      initialRoute: Routes.splashView,
      onGenerateRoute: StackedRouter().onGenerateRoute,
      navigatorKey: StackedService.navigatorKey,
      navigatorObservers: [
        StackedService.routeObserver,
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('bn'),
        Locale('hi'),
      ],
      locale: localeModel.locale,
    );
  }
}
