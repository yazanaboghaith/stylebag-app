import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:stylebag/view/auth/login/LogIn.dart';
import 'package:stylebag/view/const/Colors.dart';
import 'package:stylebag/view/const/MultiProvider.dart';

void main() {
  runApp(stylebag());
}

class stylebag extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: listProviders,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: Locale('ar'),

        supportedLocales: [Locale('ar')],

        localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],

        localeResolutionCallback: (locale, supportedLocales) {
          if (locale == null) {
            return supportedLocales.first;
          }
          for (var supportedLocale in supportedLocales) {
            if (supportedLocale.languageCode == locale.languageCode) {
              return supportedLocale;
            }
          }
          return supportedLocales.first;
        },

        theme: ThemeData(
          fontFamily: 'Cairo',
          appBarTheme: AppBarTheme(color: KPrimareyColor),
        ),

        home: LogIn(),
      ),
    );
  }
}
