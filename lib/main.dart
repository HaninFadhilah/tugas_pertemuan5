import 'package:flutter/material.dart';
import 'counter_mod.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => CounterMod(),
        '/dashboards': (context) => CounterPage(),
      },
    );
  }
}