import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'Tank.dart';

class RocketComponent extends SpriteComponent with HasGameRef<FlameGame>, CollisionCallbacks {
  final VoidCallback onCollisionWithTank;
  final double speed = 250.0;

  RocketComponent({required this.onCollisionWithTank});

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.images.load('rocket.png').then((img) => Sprite(img));
    size = Vector2(50, 70);
    anchor = Anchor.center;
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    // Move horizontally to the left towards the stationary tank
    position.x -= speed * dt;
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    // Trigger collision event if we hit the tank
    if (other is TankComponent) {
      onCollisionWithTank();
      removeFromParent(); // Rocket disappears on impact
    }
  }
}