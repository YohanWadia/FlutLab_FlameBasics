import 'package:flame/components.dart';
import 'package:flame/game.dart';

class Sprite1 extends Component with HasGameRef<FlameGame> {
  late SpriteComponent staticSprite;
  late SpriteComponent movingSprite;

  // Speed for our auto-moving sprite (pixels per second)
  final double moveSpeed = 150.0;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // 1. Load the static sprite at a fixed location (e.g., center-left)
    staticSprite = SpriteComponent()
      ..sprite = await gameRef.loadSprite('rocket.png')
      ..size = Vector2(50, 80)
      ..position = Vector2(100, 200)
      ..anchor = Anchor.center;

    add(staticSprite);

    // 2. Load the auto-moving sprite starting on at the bottom
    movingSprite = SpriteComponent()
      ..sprite = await gameRef.loadSprite('rocket.png')
      ..size = Vector2(110, 175)
      ..position = Vector2(350, gameRef.size.y - 10)
      ..anchor = Anchor.center;

    add(movingSprite);
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Automatically move the sprite from right to left
    movingSprite.position.y -= moveSpeed * dt;

    // If it goes completely above the screen, wrap it back to the bottom!
    if (movingSprite.position.y < -100) {
      movingSprite.position.y = gameRef.size.y + 100;
    }
  }
}