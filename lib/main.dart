import 'package:flutter/material.dart';
import 'package:help_me/pages/create_history.dart';
import 'package:help_me/pages/detail_history.dart';
import 'package:help_me/pages/history_list.dart';
import 'package:help_me/pages/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Help Me',
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginHome(),
        '/history_list': (context) => const StoryHome(),
        '/create_history': (context) => const CreateStoryHome(),
        '/detail_history': (context) => const MyAppDetails(),
      },
    );
  }
}