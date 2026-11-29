
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:capstone_dacula/firebase_options.dart';
import 'package:capstone_dacula/screens/activities_screen.dart';

const Color kMaroon = Color(0xFF701C2D);
const Color kGold = Color(0xFFE9B949);
const Color kWhite = Color(0xFFFFFFFF);
const Color kCream = Color(0xFFFAF4E4);
const Color kLightGray = Color(0xFFF5F5F5);
const Color kTextGray = Color(0xFF666666);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  if (FirebaseAuth.instance.currentUser == null) {
    await FirebaseAuth.instance.signInAnonymously();
  }

  runApp(const CampusHubApp());
}

class CampusHubApp extends StatelessWidget {
  const CampusHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wildcats Student Feedback',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: kWhite,

        colorScheme: ColorScheme.fromSeed(
          seedColor: kMaroon,
          primary: kMaroon,
          onPrimary: kWhite,
          secondary: kGold,
          onSecondary: kMaroon,
          surface: kWhite,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: kMaroon,
          foregroundColor: kWhite,
          elevation: 0,
          scrolledUnderElevation: 0,
          toolbarHeight: 70,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: kWhite,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: kMaroon,
          ),
          headlineMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: kMaroon,
          ),
          headlineSmall: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: kMaroon,
          ),
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: kMaroon,
          ),
          titleMedium: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: kMaroon,
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            color: kTextGray,
            height: 1.5,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: kTextGray,
          ),
          bodySmall: TextStyle(
            fontSize: 12,
            color: kTextGray,
          ),
          displaySmall: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: kMaroon,
          ),
        ),

        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: kMaroon,
            foregroundColor: kWhite,
            minimumSize: const Size(0, 54),
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: kMaroon,
            minimumSize: const Size(0, 50),
            side: const BorderSide(color: kMaroon),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kWhite,
          contentPadding: const EdgeInsets.all(16),
          labelStyle: const TextStyle(color: kMaroon),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: Color(0xFFD5D5D5),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: kMaroon,
              width: 2,
            ),
          ),
        ),

        cardTheme: CardThemeData(
          color: kWhite,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(
              color: Color(0xFFE5E5E5),
            ),
          ),
        ),

        floatingActionButtonTheme:
            const FloatingActionButtonThemeData(
          backgroundColor: kMaroon,
          foregroundColor: kWhite,
        ),

        chipTheme: ChipThemeData(
          backgroundColor: kCream,
          side: BorderSide.none,
          labelStyle: const TextStyle(color: kMaroon),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),

        dividerTheme: const DividerThemeData(
          color: Color(0xFFE5E5E5),
          thickness: 1,
        ),

        snackBarTheme: const SnackBarThemeData(
          backgroundColor: kMaroon,
          contentTextStyle: TextStyle(color: kWhite),
          behavior: SnackBarBehavior.floating,
        ),

        progressIndicatorTheme:
            const ProgressIndicatorThemeData(
          color: kMaroon,
        ),
      ),

      home: const ActivitiesScreen(),
    );
  }
}
