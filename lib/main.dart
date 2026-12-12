// Flutter's main toolkit: gives us widgets like Scaffold, Text, Card, etc.
import 'package:flutter/material.dart';

// This imports the home screen, which you'll create in the next step.
import 'pages/home_shell.dart';

// Every Flutter app starts here. runApp() shows the first widget on screen.
void main() => runApp(const MyApp());

// MyApp is a StatelessWidget: it never changes, it only sets up the app.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp is the root of the app: title, theme and the first page.
    return MaterialApp(
      title: 'Nicanor_Bataluna',
      debugShowCheckedModeBanner: false, // hides the red "DEBUG" ribbon
      theme: ThemeData(
        colorSchemeSeed: Colors.green, // the whole app uses green colors
        useMaterial3: true,
      ),
      home: const HomeShell(), // the first screen shown
    );
  }
}