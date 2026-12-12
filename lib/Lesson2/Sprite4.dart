import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/services.dart';

class Sprite4 extends SpriteComponent with HasGameRef<FlameGame>, KeyboardHandler {

  // Movement speed pixels per second
  final double speed = 200.0;

  // Track movement directions based on keys pressed
  int horizontalDirection = 0;
  int verticalDirection = 0;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    sprite = await gameRef.loadSprite('tank.png');
    size = Vector2(100, 100);
    position = gameRef.size / 2;
    anchor = Anchor.center;
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    // Reset directions
    horizontalDirection = 0;
    verticalDirection = 0;

    //left/right arrowKeys will fire for all events, Down,UP,REPEAT
    if (keysPressed.contains(LogicalKeyboardKey.arrowLeft)) {
      horizontalDirection -= 1;
    }
    if (keysPressed.contains(LogicalKeyboardKey.arrowRight)) {
      horizontalDirection += 1;
    }

    // Check vertical arrow keys ... will fire for all events, Down,UP,REPEAT
    if (keysPressed.contains(LogicalKeyboardKey.arrowUp)) {
      verticalDirection -= 1;
    }
    if (keysPressed.contains(LogicalKeyboardKey.arrowDown)) {
      verticalDirection += 1;
    }


    //CLEAN FLIPPING LOGIC: Only change scale when direction changes
    if (horizontalDirection < 0 && scale.x > 0) {
      scale.x = -scale.x; // Face left opposite sign
    } else if (horizontalDirection > 0 && scale.x < 0) {
      scale.x = scale.x.abs(); // Face right, abs will make it +ve
    }


    // Scaling via Keys ---
    // By checking `event is KeyDownEvent`, this ONLY fires once per press,
    // and for X Z C... we consider scale with +ve or -ve
    if (event is KeyDownEvent) {
      double facingDirection = (scale.x > 0)? 1 : -1; //find out the direction
      if (keysPressed.contains(LogicalKeyboardKey.keyZ)) {
        scale = Vector2(0.7 * facingDirection, 0.7);
      } else if (keysPressed.contains(LogicalKeyboardKey.keyX)) {
        scale = Vector2(1.5 * facingDirection, 1.5);
      } else if (keysPressed.contains(LogicalKeyboardKey.keyC)) {
        scale = Vector2(1.0 * facingDirection, 1.0);
      }
    }

    return true;
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Apply movement smoothly using delta time (dt)
    position.x += horizontalDirection * speed * dt;
    position.y += verticalDirection * speed * dt;

    //perfect clamping takes place only when you consider the Anchor
    position.x = position.x.clamp(0, gameRef.size.x);
    position.y = position.y.clamp(0, gameRef.size.y);
  }
}