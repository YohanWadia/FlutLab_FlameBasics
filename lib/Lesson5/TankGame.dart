import 'dart:ui';

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'BattleTank.dart';
import 'package:flame/components.dart';
import 'package:flame/input.dart';
import 'package:flame/text.dart';


class TankGame extends FlameGame with HasGameRef, HasCollisionDetection {

  int? winner;
  late RectangleComponent screenCover;
  late SpriteComponent popupBox;
  late SpriteButtonComponent closeButton;
  late TextComponent closeButtonText;
  late TextComponent messageTxt;


  @override
  Future<void> onLoad() async {
    super.onLoad();
    add(BattleTank(playerNumber: 1));
    add(BattleTank(playerNumber: 2));
  }



  // 👉 Add this method to handle game over logic
  Future<void> triggerGameOver(int winningPlayer) async {
    winner = winningPlayer;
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
      text: 'Player $winningPlayer WINS!',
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

    closeButton = SpriteButtonComponent(
      button: normalBtn,
      buttonDown: pressedBtn,
      size: Vector2(140, 40),
      position: Vector2(200, 145),
      anchor: Anchor.center,
      onPressed: () {
        closePopup();
      },
    );

    closeButtonText = TextComponent(
      text: 'Close',
      position: Vector2(70, 20),
      anchor: Anchor.center,
      textRenderer: TextPaint(
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
      ),
    );
    closeButton.add(closeButtonText);
    popupBox.add(closeButton);
  }

  void closePopup() {
    screenCover.removeFromParent();
    popupBox.removeFromParent();
  }




}