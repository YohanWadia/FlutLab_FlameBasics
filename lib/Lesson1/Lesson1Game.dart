import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'ColorBackground.dart';
import 'ImageBackground.dart';
import 'ScrollingBackground.dart';
import 'MyPlane.dart';

class Lesson1Game extends FlameGame {
  late final background;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // STEP 1: Just add a solid color background with a Paint
    Paint myPaint = Paint();
    myPaint.color = Colors.blueAccent;
    //final background = ColorBackground(size, myPaint);

    //background = ColorBackground(Vector2(600,400), myPaint);
    //background.position = size / 2;
    //background.anchor = Anchor.center;




    // STEP 2:  image background
    //background = ImageBackground(size,'background.jpg');




    // STEP 3:  scrolling backgrounds!
    background = ScrollingBackground('bkgd1.jpg', 'bkgd2.jpg');
    background.scrollSpeed = 100;






    // Add it to the game stage
    add(background);



    //Bonus
   //MyPlane plane = MyPlane('plane.png');
    //add(plane);
  }
}