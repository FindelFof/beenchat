import 'package:flutter/material.dart';
import 'package:beenchat/core/constants/app_constants.dart';
import 'package:beenchat/presentation/pages/splash_page.dart';

void main() {
  runApp(const BeenChatApp());
}

class BeenChatApp extends StatelessWidget {
  const BeenChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const SplashPage(),
    );
  }
}
