import 'package:client_mobile/screens/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ------------------------------
      // In Dart, hex color #125447 is 
      // written as Color(0xFF125447), 
      // where 0xFF is 100% visibility / alpha.
      // ------------------------------
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A7A68), // Medical green from web buttons
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF125447), // Deep medical green from web headers
          foregroundColor: Colors.white,      // Makes title text and back/drawer icons white
          centerTitle: false,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const HomeScreen() // ------- DEFAULT SCREEN ROUTE -------
    );
  }
}