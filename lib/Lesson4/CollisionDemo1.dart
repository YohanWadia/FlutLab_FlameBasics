// Lesson4/CollisionDemo1.dart
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';

class CollisionDemo1 extends Component with HasGameRef<FlameGame> {
  late SpriteComponent rectTank;
  late SpriteComponent circleTank;
  late SpriteComponent customTank;

  @override
  Future<void> onLoad() async {
    super.onLoad();

    final tankImage = await gameRef.images.load('tank.png');

    // Shared yellow stroke paint
    final yellowStroke = Paint()
      ..color = Colors.yellow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

    // 1. RECTANGULAR HITBOX (Notice debugMode is left OFF / false)
    rectTank = SpriteComponent(
      sprite: Sprite(tankImage),
      size: Vector2(130, 130),
      position: Vector2(50, 50),
    );
    rectTank.add(
      RectangleHitbox()
        ..paint = yellowStroke
        ..renderShape = true, // Forces the hitbox shape itself to render!
    );
    add(rectTank);

    // 2. CIRCULAR HITBOX (Hugs the circle, no square box!)
    circleTank = SpriteComponent(
      sprite: Sprite(tankImage),
      size: Vector2(130, 130),
      position: Vector2(220, 220),
    );
    circleTank.add(
      CircleHitbox()
        ..paint = yellowStroke
        ..renderShape = true, // Forces just the circle shape to render!
    );
    add(circleTank);

    // 3. CUSTOM POLYGON HITBOX (Hugs the custom vertex points!)
    customTank = SpriteComponent(
      sprite: Sprite(tankImage),
      size: Vector2(130, 130),
      position: Vector2(50, 350),
    );
    customTank.add(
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
        ..renderShape = true, // Forces just the polygon shape to render!
    );

    add(customTank);
  }
}