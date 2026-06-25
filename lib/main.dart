import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/story_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: PebloApp(),
    ),
  );
}

class PebloApp extends StatelessWidget {
  const PebloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Story Pals',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,

        scaffoldBackgroundColor: const Color(0xFF2D1B69),

        textTheme: GoogleFonts.nunitoTextTheme(),

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFD93D),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 12,
            shadowColor: const Color(0xFFFFD93D),

            minimumSize: const Size(
              double.infinity,
              64,
            ),

            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(40),
            ),
          ),
        ),
      ),

      home: const StoryScreen(),
    );
  }
}