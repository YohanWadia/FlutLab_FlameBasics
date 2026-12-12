import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flame_audio/flame_audio.dart';

import 'BattleTank.dart';


class Bullet extends SpriteComponent with HasGameRef, CollisionCallbacks {
  final int shooterDirection;
  final int shooterPlayerNumber;
  final double speed = 400.0;

  Bullet(this.shooterPlayerNumber , this.shooterDirection);

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.images.load('bullet.png').then((img) => Sprite(img));
    size = Vector2(10,30);
    //set the direction of the bullet according to the shootersDirections
    angle = 1.57 * shooterDirection;
    // Add hitbox
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.x += shooterDirection * speed * dt;

    // Remove bullet if it goes off-screen
    if (position.x < 0 || position.x > gameRef.size.x) {
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);

    // Only hit the opposing player's tank
    if (other is BattleTank && other.playerNumber != shooterPlayerNumber) {
      other.takeHit();
      removeFromParent();
    }
  }
}