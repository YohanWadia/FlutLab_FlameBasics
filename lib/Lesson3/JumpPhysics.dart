import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'package:flutter/services.dart';

class JumpPhysics extends SpriteComponent
    with HasGameRef<FlameGame>, KeyboardHandler {

  // Vertical physics variables
  bool isJumping = false;
  double netJump = 0.0; // how much do we change Y value by
  final double gravity = 1000.0; // pulling down value in 1 sec
  final double jump = -800.0; // amount the jump can cover
  late final double startingLevel; //y value when started the jump

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Load the simple rocket sprite
    sprite = await gameRef.loadSprite('rocket.png');

    // Size, anchor, and starting floor position
    size = Vector2(60, 100);
    anchor = Anchor.center;
    position = Vector2(gameRef.size.x / 2, gameRef.size.y - 100);
    startingLevel = position.y; // Save the floor position
  }

  @override
  void update(double dt) {
    super.update(dt);

    // If the rocket is jumping or falling, apply gravity physics
    if (isJumping) {
      double gravityATM = gravity * dt; //gravity At That Moment(ATM)
      netJump = netJump + gravityATM;      // After Gravity pulls what is left in yChange
      position.y += netJump * dt;    // Update vertical position as yChange x deltaTime

      //print("$gravityATM  $yChange  ${position.y}");

      // Land back on the ground
      if (position.y >= startingLevel) {
        position.y = startingLevel;
        isJumping = false;
        netJump = 0.0; //set it back to 0
      }
    }
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    // Only trigger on key down
    if (event is! KeyDownEvent) return true;

    // Use ONLY the Up Arrow key to jump
    if (keysPressed.contains(LogicalKeyboardKey.arrowUp)) {
      if (!isJumping) {
        isJumping = true;
        netJump = jump; // Give it an initial upward boost!
      }
    }

    return true;
  }
}