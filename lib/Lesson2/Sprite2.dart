import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/services.dart';

class Sprite2 extends Component with HasGameRef<FlameGame>, KeyboardHandler {
  late SpriteComponent stepSprite;
  late SpriteComponent continuousSprite;

  // Movement speed for the continuous sprite (pixels per second)
  final double movingBy = 200.0;

  // Current velocity vector for the continuous sprite
  Vector2 velocity = Vector2.zero();

  // Step size for the step-by-step sprite
  final double stepSize = 30.0;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // 1. Step-by-step Sprite (positioned on the upper half)
    stepSprite = SpriteComponent()
      ..sprite = await gameRef.loadSprite('tank.png') // Swap with any asset
      ..size = Vector2(60, 60)
      ..position = Vector2(200, 150)
      ..anchor = Anchor.center;
    add(stepSprite);

    // 2. Continuous Flow Sprite (positioned on the lower half)
    continuousSprite = SpriteComponent()
      ..sprite = await gameRef.loadSprite('tank.png') // Swap with any asset
      ..size = Vector2(60, 60)
      ..position = Vector2(200, 350)
      ..anchor = Anchor.center;
    add(continuousSprite);
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    // We only want to trigger actions on KeyDown to prevent multi-trigger spam
    if (event is KeyDownEvent) {

      // --- STEP SPRITE LOGIC (Discrete / One tap = one step) ---
      if (keysPressed.contains(LogicalKeyboardKey.arrowUp)) {
        stepSprite.position.y -= stepSize;
      } else if (keysPressed.contains(LogicalKeyboardKey.arrowDown)) {
        stepSprite.position.y += stepSize;
      } else if (keysPressed.contains(LogicalKeyboardKey.arrowLeft)) {
        stepSprite.position.x -= stepSize;
      } else if (keysPressed.contains(LogicalKeyboardKey.arrowRight)) {
        stepSprite.position.x += stepSize;
      }

      // --- CONTINUOUS SPRITE LOGIC (Changes direction/velocity vector) ---
      // W, A, S, D keys control the continuous sprite so it doesn't conflict with arrows
      if (keysPressed.contains(LogicalKeyboardKey.keyW)) {
        velocity = Vector2(0, -movingBy);
      } else if (keysPressed.contains(LogicalKeyboardKey.keyS)) {
        velocity = Vector2(0, movingBy);
      } else if (keysPressed.contains(LogicalKeyboardKey.keyA)) {
        velocity = Vector2(-movingBy, 0);
      } else if (keysPressed.contains(LogicalKeyboardKey.keyD)) {
        velocity = Vector2(movingBy, 0);
      }
    }

    return super.onKeyEvent(event, keysPressed);
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Update continuous sprite position based on its velocity vector every frame
    continuousSprite.position += velocity * dt;
  }
}