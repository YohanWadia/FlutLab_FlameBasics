import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/collisions.dart';
import 'package:flame/sprite.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'TankGame.dart';
import 'Bullet.dart';

class BattleTank extends SpriteComponent
    with KeyboardHandler, HasGameRef<TankGame>, CollisionCallbacks {
  final int playerNumber;
  double speed = 200.0;
  int horizontalDirection = 0;
  int lives = 3;
  bool isDestroyed = false;

  BattleTank({required this.playerNumber});

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.images.load('tank.png').then((img) => Sprite(img));
    size = Vector2(130, 130);

    // Position Player 1 on the left-center, Player 2 on the right
    if (playerNumber == 1) {
      position = Vector2(100, 350);
      scale.x = 1.0; // Facing right
    } else {
      position = Vector2(700, 350);
      scale.x = -1.0; // Facing left
    }

    final yellowStroke = Paint()
      ..color = Colors.yellow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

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
    // Player 1 controls: A / D to move, W to shoot
    if (playerNumber == 1) {
      horizontalDirection = 0;
      if (keysPressed.contains(LogicalKeyboardKey.keyA)) {
        horizontalDirection = -1;
      }
      if (keysPressed.contains(LogicalKeyboardKey.keyD)) {
        horizontalDirection = 1;
      }
      if (event is KeyDownEvent &&
          event.logicalKey == LogicalKeyboardKey.keyW) {
        shoot();
      }
      //print("1. $playerNumber : $horizontalDirection | ${scale.x}");
    }
    // Player 2 controls: Left / Right arrows to move, Spacebar to shoot
    else if (playerNumber == 2) {
      horizontalDirection = 0;
      if (keysPressed.contains(LogicalKeyboardKey.arrowLeft)) {
        horizontalDirection = -1;
      }
      if (keysPressed.contains(LogicalKeyboardKey.arrowRight)) {
        horizontalDirection = 1;
      }
      if (event is KeyDownEvent &&
          event.logicalKey == LogicalKeyboardKey.space) {
        shoot();
      }
      //print("2. $playerNumber : $horizontalDirection | ${scale.x}");
    }

    return true;
  }

  void shoot() {
    if (isDestroyed) return;
    final bullet = Bullet(playerNumber, scale.x.sign.toInt());
    //set the bullets position according to facing right(1) or left(-1)
    if (scale.x.sign > 0) {
      bullet.position = Vector2(position.x + 120, position.y + 20);
    } //right
    else {
      bullet.position = Vector2(position.x - 120, position.y + 20);
    } //left
    gameRef.add(bullet);
    // Play gunshot audio
    FlameAudio.play('gunshot.mp3');
  }

  void takeHit() {
    if (isDestroyed) return;
    lives--;
    // Play explosion animation and audio
    triggerExplosion();
    FlameAudio.play('explosion.mp3');

    if (lives <= 0) {
      isDestroyed = true;
      removeFromParent();
      gameRef.triggerGameOver(
        playerNumber == 1 ? 2 : 1,
      ); // Declare the other player winner
    }
  }

  void triggerExplosion() async {
    final explosionImage = await gameRef.images.load('explosion.png');
    // Assuming explosion.png is a sprite sheet with 8 horizontal frames
    final spriteSheet = SpriteSheet(
      image: explosionImage,
      srcSize: Vector2(256, 256),
    );

    final explosionAnimation = SpriteAnimationComponent(
      animation: spriteSheet.createAnimation(
        row: 0,
        stepTime: 0.05,
        to: 8,
        loop: false,
      ),
      size: Vector2(130, 130),
      anchor: Anchor.center,
      position: center.clone(),
      removeOnFinish: true,
    );
    gameRef.add(explosionAnimation);
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);

    // Tank-to-tank bump mechanic
    if (other is BattleTank) {
      if (playerNumber == 1) {
        position.x -= 50; // Ply 1 moves 50 back[cite: 1]
      } else {
        position.x += 50; // Ply 2 moves 50 back[cite: 1]
      }
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (horizontalDirection != 0) {
      position.x += horizontalDirection * speed * dt;
      if (horizontalDirection > 0) {
        scale.x = 1.0;
      } else {
        scale.x = -1.0;
      }
    }
  }
}
