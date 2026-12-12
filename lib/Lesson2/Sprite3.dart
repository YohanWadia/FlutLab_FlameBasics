import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';

class Sprite3 extends SpriteComponent with HasGameRef<FlameGame>, TapCallbacks {
  // Track which effect we are on so they happen one at a time
  int effectStep = 0;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    sprite = await gameRef.loadSprite('tank.png');
    size = Vector2(100, 100);
    position = gameRef.size / 2;
    anchor = Anchor.center;
  }

  @override
  bool onTapDown(TapDownEvent event) {
    // Clear any currently running effects before starting the next single one
    removeAll(children.whereType<Effect>());

    switch (effectStep) {
      case 0:
      // --- 1. SCALE EFFECT ---
        add(ScaleEffect.by(
          Vector2(1.4, 1.4),
          EffectController(duration: 0.3, reverseDuration: 0.3),
        ));
        break;

      case 1:
      // --- 2. ROTATION EFFECT ---
        add(RotateEffect.by(
          6.28, // Half turn (180 degrees) is 3.14
          EffectController(duration: 0.4),
        ));
        break;

      case 2:
      // --- 3. TINT EFFECT ---
        add(ColorEffect(
          Colors.red,
          EffectController(duration: 0.3, reverseDuration: 0.3),
          opacityFrom: 0.0,
          opacityTo: 0.7, // Blend intensity
        ));
        break;

      case 3:
      // --- 4. OPACITY (FADE) EFFECT ---
        add(OpacityEffect.fadeOut(
          EffectController(duration: 0.3, reverseDuration: 0.3),
        ));
        break;

      case 4:
      // --- 5. FLASH EFFECT (Rapid opacity pulse) ---
        add(OpacityEffect.fadeOut(
          EffectController(duration: 0.1,
              reverseDuration: 0.1,
              repeatCount: 3), // infinite: true),
        ));
        break;


      case 5:
      // --- 6. HORIZONTAL FLIP EFFECT ---
      // Just multiply by -1 to flip back and forth instantly on every tap!
        scale.x = scale.x * -1;
        break;
    }

    // Move to the next effect step, and loop back to 0 after the last one
    effectStep = (effectStep + 1) % 6;

    return true;
  }
}