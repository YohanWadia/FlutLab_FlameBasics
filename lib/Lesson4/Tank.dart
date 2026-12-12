import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/collisions.dart';

class TankComponent extends SpriteComponent with HasGameRef<FlameGame> {
  @override
  Future<void> onLoad() async {
    sprite = await gameRef.images.load('tank.png').then((img) => Sprite(img));
    size = Vector2(80, 70);
    anchor = Anchor.center;
    add(RectangleHitbox()); // Standard bounding box for collisions
  }
}