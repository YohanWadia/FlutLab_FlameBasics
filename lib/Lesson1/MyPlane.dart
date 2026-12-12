import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'Lesson1Game.dart';

class MyPlane extends SpriteComponent
    with TapCallbacks, HasGameReference<Lesson1Game> {
  final String imageName;

  MyPlane(this.imageName);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    sprite = await game.loadSprite(imageName);
    size = Vector2(70, 30);
    anchor = Anchor.centerLeft;
    // Center-left of the screen (a little padding from the left edge)
    position = Vector2(25, game.size.y / 2);
  }

  @override
  void onTapDown(TapDownEvent event) {
    game.background.scrollSpeed = 200;
  }
}