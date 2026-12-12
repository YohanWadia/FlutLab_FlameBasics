import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class MovingTank extends SpriteComponent with KeyboardHandler, HasGameRef {
  double speed = 200.0;
  int horizontalDirection = 0;



  @override
  Future<void> onLoad() async {
    sprite = await gameRef.images.load('tank.png').then((img) => Sprite(img));
    size = Vector2(130, 130);
    position = Vector2(50, 350);

    // Yellow stroke paint to visualize the hitbox shape
    final yellowStroke = Paint()
      ..color = Colors.yellow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

    // Add our custom PolygonHitbox
    add(
      PolygonHitbox([
        Vector2(10, 60),
        Vector2(30, 15),
        Vector2(120, 5),
        Vector2(130, 110),
        Vector2(110, 130),
        Vector2(30, 130),
        Vector2(0, 110),
      ])
        ..paint = yellowStroke
        ..renderShape = true,
    );
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    horizontalDirection = 0;

    // Listen for Left/Right arrows
    if (keysPressed.contains(LogicalKeyboardKey.arrowLeft) ) {
      horizontalDirection = -1;
    }
    if (keysPressed.contains(LogicalKeyboardKey.arrowRight)) {
      horizontalDirection = 1;
    }
    return true;
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (horizontalDirection != 0) {
      // Move horizontally
      position.x += horizontalDirection * speed * dt;

      // Flip sprite and its child hitbox automatically via scale.x
      if (horizontalDirection > 0) {
        scale.x = 1.0; // Facing right
      } else {
        scale.x = -1.0; // Facing left (mirrors sprite & hitbox together)
      }
    }
  }
}