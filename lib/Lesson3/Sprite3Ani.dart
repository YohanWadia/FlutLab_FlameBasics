// Lesson3/Sprite1Ani.dart
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'package:flame_audio/flame_audio.dart'; // Import flame audio
import 'package:flutter/services.dart';

class Sprite3Ani extends SpriteAnimationGroupComponent<String>
    with HasGameRef<FlameGame>, KeyboardHandler {

  // Movement & Physics
  final double moveSpeed = 200.0;
  int horizontalDirection = 0;

  // Vertical jump physics variables
  bool isJumping = false;
  double yVelocity = 0.0;
  final double gravity = 800.0;
  final double jumpStrength = -400.0;
  late final double groundY; // Stores the original floor position

  late String prev_current ;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // 1. Load the full image sheet
    final image = await gameRef.images.load('marioSprite.png');

    // 2. Define animations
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

    current = 'idle';

    // Size, anchor, and ground positioning
    size = Vector2(80, 157);
    anchor = Anchor.center;
    position = Vector2(gameRef.size.x / 2, gameRef.size.y / 2 + 50);
    groundY = position.y; // Save initial floor level

    // 3. Play looping background music from game start
    FlameAudio.bgm.initialize();
    FlameAudio.bgm.play('backmusic.mp3');
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Horizontal movement clamping
    position.x += horizontalDirection * moveSpeed * dt;
    position.x = position.x.clamp(40.0, gameRef.size.x - 40.0);

    // Vertical gravity and jump logic
    if (isJumping) {
      yVelocity += gravity * dt;
      position.y += yVelocity * dt;

      // Check if Mario has landed back on the ground
      if (position.y >= groundY) {
        position.y = groundY;
        isJumping = false;
        yVelocity = 0.0;
        current = prev_current;
      }
    }
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    // Only trigger actions on key down to prevent spamming audio/jumps
    if (event is! KeyDownEvent) return true;

    // Horizontal directions
    horizontalDirection = 0;
    if (keysPressed.contains(LogicalKeyboardKey.arrowLeft)) {
      horizontalDirection = -1;
      scale.x = -1.0; // Flip left
    } else if (keysPressed.contains(LogicalKeyboardKey.arrowRight)) {
      horizontalDirection = 1;
      scale.x = 1.0;  // Face right
    }

    // Spacebar for Jump (with sound effect!)
    if (keysPressed.contains(LogicalKeyboardKey.space)) {
      if (!isJumping) {
        isJumping = true;
        yVelocity = jumpStrength;
        prev_current = current!;
        current = 'jump';

        // Play jump sound effect once
        FlameAudio.play('jump.mp3');
      }
    }
    // Down Arrow for Sitting
    else if (keysPressed.contains(LogicalKeyboardKey.arrowDown)) {
      current = 'sit';
    }
    // Running or Idle states
    else if (horizontalDirection != 0) {
      current = 'run';
    } else if (!isJumping) {
      current = 'idle';
    }

    return true;
  }
}