import 'package:flame/game.dart';
import 'package:flame_basics/Lesson4/Lesson4Game.dart';
import 'package:flutter/material.dart';
import 'Lesson1/Lesson1Game.dart';
import 'Lesson2/Lesson2Game.dart';
import 'Lesson3/Lesson3Game.dart';
import 'Lesson5/Lesson5Game.dart';

void main() {
  // Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Create a FocusNode for the game
  final FocusNode focusNode = FocusNode();


  // Run the app with standard GameWidget and our game instance
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: GameWidget(
          game:  Lesson1Game(), //Lesson5Game(), //Lesson4Game(), //Lesson3Game(), //Lesson2Game(), // Lesson1Game(),
          focusNode: focusNode, // Attach the focus node here!
        ),
      ),
    ),
  );



  // Request focus immediately after app starts
  WidgetsBinding.instance.addPostFrameCallback((_) {
    focusNode.requestFocus();
  });
}