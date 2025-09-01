import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:travel_app/models/travel_filter.dart';
import 'package:travel_app/screens/main_tab_view.dart';
import 'package:travel_app/services/auth_service.dart';
import 'firebase_options.dart';
import 'package:provider/provider.dart';
import 'package:travel_app/providers/auth_provider.dart';
import 'package:travel_app/screens/login_view.dart';
import 'package:travel_app/providers/travel_provider.dart';
import 'package:travel_app/services/travel_service.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:travel_app/l10n/app_localizations.dart';
import 'package:travel_app/providers/locale_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(authService: AuthService(googleSignIn: GoogleSignIn()))),
        ChangeNotifierProvider(create: (_) => TravelProvider(travelService: TravelService(), filter: TravelFilter())),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
      ],
      child: Consumer<LocaleProvider>(
        builder: (context, localeProvider, _) {
          return MaterialApp(
            locale: localeProvider.locale,
            supportedLocales:  [Locale('de'), Locale('en'), Locale('tr')],

            theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Color.fromRGBO(28, 14, 39, 1) , primary: Color.fromRGBO(54, 27, 75, 1) , ),
             scaffoldBackgroundColor: Color.fromRGBO(14, 4, 23, 1),
             appBarTheme: AppBarTheme(color: Color.fromRGBO(14, 4, 23, 1),),
             bottomNavigationBarTheme: BottomNavigationBarThemeData(backgroundColor:  Color.fromRGBO(14, 4, 23, 1) ,selectedItemColor:  Color.fromRGBO(255, 240, 255, 1), unselectedItemColor: Color.fromRGBO(255, 240, 255, 0.4) ),

             cardTheme: CardThemeData( color: Color.fromRGBO(32, 16, 45, 1)),
             iconButtonTheme: IconButtonThemeData(style: ButtonStyle(iconColor: WidgetStatePropertyAll(Color.fromRGBO(255, 240, 255, 1)) )),
             dividerColor: Color.fromRGBO(255, 240, 255, 1),
             iconTheme: IconThemeData(color:Color.fromRGBO(255, 240, 255, 1)),
             inputDecorationTheme: InputDecorationTheme(prefixIconColor: Color.fromRGBO(255, 240, 255, 1) , labelStyle: TextStyle(color:Color.fromRGBO(255, 240, 255, 1) )),
             expansionTileTheme: ExpansionTileThemeData(iconColor: Color.fromRGBO(255, 240, 255, 1) , collapsedIconColor: Color.fromRGBO(255, 240, 255, 1) , collapsedTextColor: Color.fromRGBO(255, 240, 255, 1) , textColor: Color.fromRGBO(255, 240, 255, 1) ),
             
             textTheme: TextTheme(
              titleLarge: TextStyle(color: Color.fromRGBO(255, 240, 255, 1)),
              titleMedium: TextStyle(color: Color.fromRGBO(255, 240, 255, 1)),
              titleSmall: TextStyle(color: Color.fromRGBO(255, 240, 255, 1)),

              headlineMedium: TextStyle(color: Color.fromRGBO(255, 240, 255, 1)),
              headlineLarge: TextStyle(color: Color.fromRGBO(255, 240, 255, 1)),
              headlineSmall: TextStyle(color: Color.fromRGBO(255, 240, 255, 1)),

              displayLarge: TextStyle(color: Color.fromRGBO(255, 240, 255, 1)),
              displayMedium: TextStyle(color: Color.fromRGBO(255, 240, 255, 1)),
              displaySmall: TextStyle(color: Color.fromRGBO(255, 240, 255, 1)),

              bodyLarge: TextStyle(color: Color.fromRGBO(255, 240, 255, 1)),
              bodyMedium: TextStyle(color: Color.fromRGBO(255, 240, 255, 1)),
              bodySmall: TextStyle(color: Color.fromRGBO(255, 240, 255, 1)),
              
             )
            ),

            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],

            home: Consumer<AuthProvider>(
              builder: (context, authProvider, _) {
                if (authProvider.user != null) {
                  return const MainTabView();
                } else {
                  return LoginView(authProvider: authProvider);
                }
              },
            ),
          );
        },
      ),
    );
  }
}
