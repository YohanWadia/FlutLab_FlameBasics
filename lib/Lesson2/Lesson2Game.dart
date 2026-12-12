import 'package:flame/game.dart';
import 'package:flame_basics/Lesson2/Sprite4.dart';
import 'package:flutter/material.dart';
import 'KeyDebuggerGame.dart';
import 'Sprite1.dart';
import 'Sprite2.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';

import 'Sprite3.dart';

class Lesson2Game extends FlameGame with HasKeyboardHandlerComponents {
  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // STEP 1: Load Sprite1 demo (Static + Automatic Moving Sprite)
    //final spriteDemo = Sprite1();

    //UNDERSTAND KEY EVENTS
    //final spriteDemo = KeyDebuggerGame();


    // STEP 2: Load Sprite2 demo (KeyDOWN Controls: Step vs Continuous)
    //final spriteDemo = Sprite2();


    // STEP 3: Load Sprite3 demo (Flame Effects & Tap Interactions)
    //final spriteDemo = Sprite3();

    // STEP 4: Load Sprite4 demo (KeyPRESSED with clamping)
    final spriteDemo = Sprite4();

    add(spriteDemo);
  }
}