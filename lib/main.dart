import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:help_me/pages/create_history.dart';
import 'package:help_me/pages/detail_history.dart';
import 'package:help_me/pages/history_list.dart';
import 'package:help_me/pages/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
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
        '/login': (context) => const LoginScreen(),
        '/history_list': (context) => const FeedScreen(),
        '/create_history': (context) => const CreateStoryScreen(),
        '/detail_history': (context) => const StoryDetailsScreen(),
      },
    );
  }
}