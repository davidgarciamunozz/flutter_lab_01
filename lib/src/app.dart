import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/sign_in_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'First app',
      theme: ThemeData(
        textTheme: GoogleFonts.montserratTextTheme(),
      ),
      home: const MainScreen(),
    );
  }
}
