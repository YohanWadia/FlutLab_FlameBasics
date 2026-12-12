import 'package:flame/components.dart';
import 'package:flame/input.dart';
import 'package:flame/text.dart';
import 'package:flutter/material.dart';

class Simple_Ui extends PositionComponent with HasGameRef {
  int lives = 3;

  late TextComponent livesTextComponent;
  late SpriteButtonComponent centerButton;
  late TextComponent centerButtonText;

  bool isGameOver = false;
  late RectangleComponent screenCover;
  late SpriteComponent popupBox;
  late SpriteButtonComponent resetButton;
  late TextComponent messageTxt;
  late TextComponent resetButtonText;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // 1. --- TOP HUD: Heart x Lives ---
    final heartSprite = await gameRef.loadSprite('heart.png');
    final heartComponent = SpriteComponent(
      sprite: heartSprite,
      size: Vector2(32, 32),
      position: Vector2(20, 40),
    );
    add(heartComponent);

    livesTextComponent = TextComponent(
      text: ' x  $lives',
      position: Vector2(60, 40),
      textRenderer: TextPaint(
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
      ),
    );
    add(livesTextComponent);

    // 2. --- CENTER SPRITE BUTTON ---
    final normalSprite = await gameRef.loadSprite('btn.png');
    final pressedSprite = await gameRef.loadSprite('btn_pressed.png');

    centerButton = SpriteButtonComponent(
      button: normalSprite,
      buttonDown: pressedSprite,
      size: Vector2(220, 60),
      position: Vector2(gameRef.size.x / 2, gameRef.size.y / 2),
      anchor: Anchor.center,
      onPressed: () {
        loseLife();
      },
    );

    centerButtonText = TextComponent(
      text: 'Click to Lose Life',
      position: Vector2(110, 30),
      anchor: Anchor.center,
      textRenderer: TextPaint(
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
      ),
    );
    centerButton.add(centerButtonText);

    add(centerButton);
  }

  void loseLife() {
    if (isGameOver) return;

    if (lives > 0) {
      lives--;
      livesTextComponent.text = ' x  $lives';

      if (lives == 0) {
        isGameOver = true;
        _showWinPopup();
      }
    }
  }

  Future<void> _showWinPopup() async {
    // Semi-transparent dark background scrim behind the popup
    screenCover = RectangleComponent(
      size: gameRef.size,
      paint: Paint()..color = Colors.black.withOpacity(0.6),
    );
    add(screenCover);

    // Load popup.jpg as our dialog background
    final popupSprite = await gameRef.loadSprite('popup.jpg');

    popupBox = SpriteComponent(
      sprite: popupSprite,
      size: Vector2(400, 200),
      position: Vector2(gameRef.size.x / 2, gameRef.size.y / 2),
      anchor: Anchor.center,
    );
    add(popupBox);

    // Win Message Text inside the popup
    messageTxt = TextComponent(
      text: 'You Win!',
      position: Vector2(200, 85),
      anchor: Anchor.center,
      textRenderer: TextPaint(
        style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black87),
      ),
    );
    popupBox.add(messageTxt);

    // Reset Button inside the popup
    final normalBtn = await gameRef.loadSprite('btn.png');
    final pressedBtn = await gameRef.loadSprite('btn_pressed.png');

    resetButton = SpriteButtonComponent(
      button: normalBtn,
      buttonDown: pressedBtn,
      size: Vector2(140, 40),
      position: Vector2(200, 145),
      anchor: Anchor.center,
      onPressed: () {
        resetGame();
      },
    );

    resetButtonText = TextComponent(
      text: 'Reset',
      position: Vector2(70, 20),
      anchor: Anchor.center,
      textRenderer: TextPaint(
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
      ),
    );
    resetButton.add(resetButtonText);
    popupBox.add(resetButton);
  }

  void resetGame() {
    lives = 3;
    isGameOver = false;
    livesTextComponent.text = ' x  $lives';
    screenCover.removeFromParent();
    popupBox.removeFromParent();
  }
}