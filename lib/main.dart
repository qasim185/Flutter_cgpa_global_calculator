// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'cgpa_calculator.dart';
import 'sidebar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FutureBuilder(
        future: loadData(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return LoadingScreen();
          } else if (snapshot.hasError) {
            return const Center(child: Text('Error loading data'));
          } else {
            return const Scaffold(
              drawer: Sidebar(),
              body: CGPACalculatorScreen(),
            );
          }
        },
      ),
    );
  }

  Future loadData() async {
    await Future.delayed(const Duration(seconds: 0));
  }
}

class LoadingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
