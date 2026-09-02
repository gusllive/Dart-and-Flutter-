import 'package:flutter/material.dart';
import 'package:fokus/app/pages/home_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fokus',
      theme: ThemeData(
        useMaterial3: true,
        //textTheme: GoogleFonts.unboundedTextTheme(),
      ),
      home: const HomePage(),
    );
  }
}
