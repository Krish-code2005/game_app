import 'package:flutter/material.dart';
import 'package:quest_game/Quest/memory_game.dart';
import 'package:quest_game/Quest/splash.dart';
import 'package:quest_game/home_screen.dart';
import 'package:quest_game/music.dart';
import 'package:quest_game/reward.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: debugDisableShadows,
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Splash(
        
      ),
    );
  }
}
