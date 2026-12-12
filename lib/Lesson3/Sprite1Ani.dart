// Lesson3/Sprite1.dart
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'package:flutter/services.dart';

class Sprite1Ani extends SpriteAnimationGroupComponent<String>
    with HasGameRef<FlameGame>, KeyboardHandler {

  // Movement speed
  final double moveSpeed = 200.0;
  int horizontalDirection = 0;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // 1. Load the full image sheet
    final image = await gameRef.images.load('marioSprite.png');

    // 2. Define the individual animations based on your frame indices:
    // Frame 0: Standing (Idle)
    // Frames 1, 2, 3: Running
    // Frame 4: Jumping
    // Frame 5: Sitting
    animations = {
      'idle': SpriteAnimation.fromFrameData(
        image,
        SpriteAnimationData.sequenced(amount: 1, stepTime: 1.0, textureSize: Vector2(60, 118), texturePosition: Vector2(0, 0)),
      ),
      'run': SpriteAnimation.fromFrameData(
        image,
        SpriteAnimationData.sequenced(amount: 3, stepTime: 0.1, textureSize: Vector2(60, 118), texturePosition: Vector2(60, 0)),
      ),
      'jump': SpriteAnimation.fromFrameData(
        image,
        SpriteAnimationData.sequenced(amount: 1, stepTime: 1.0, textureSize: Vector2(60, 118), texturePosition: Vector2(240, 0)),
      ),
      'sit': SpriteAnimation.fromFrameData(
        image,
        SpriteAnimationData.sequenced(amount: 1, stepTime: 1.0, textureSize: Vector2(60, 118), texturePosition: Vector2(300, 0)),
      ),
    };

    // Set initial state
    current = 'idle';

    // Size, anchor, position
    size = Vector2(80, 157); // Scaled proportions maintaining aspect ratio
    position = Vector2(gameRef.size.x / 2, gameRef.size.y / 2);
    anchor = Anchor.center;
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Update position if moving left or right
    position.x += horizontalDirection * moveSpeed * dt;

    // Clean boundary clamping taking the anchor/sprite width into account (half of 80px = 40px)
    position.x = position.x.clamp(40.0, gameRef.size.x - 40.0);
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    // Determine horizontal movement & flipping
    horizontalDirection = 0;

    if (keysPressed.contains(LogicalKeyboardKey.arrowLeft)) {
      horizontalDirection = -1;
      scale.x = -1.0; // Flip left
    } else if (keysPressed.contains(LogicalKeyboardKey.arrowRight)) {
      horizontalDirection = 1;
      scale.x = 1.0;  // Face right
    }

    // Determine state animations based on keys
    if (keysPressed.contains(LogicalKeyboardKey.arrowUp)) {
      current = 'jump';
    } else if (keysPressed.contains(LogicalKeyboardKey.arrowDown)) {
      current = 'sit';
    } else if (horizontalDirection != 0) {
      current = 'run';
    } else {
      current = 'idle';
    }

    return true;
  }
}