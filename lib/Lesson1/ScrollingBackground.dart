import 'package:flame/components.dart';
import 'package:flame/game.dart';

class ScrollingBackground extends PositionComponent {
  final String imageFileName1, imageFileName2;
  late double scrollSpeed;

  late SpriteComponent bg1;
  late SpriteComponent bg2;

  ScrollingBackground(this.imageFileName1, this.imageFileName2);

  @override
  Future<void> onLoad() async {
    super.onLoad();

    // 1. Load the sprite fully first
    final loadedSprite1 = await Sprite.load(imageFileName1);
    final loadedSprite2 = await Sprite.load(imageFileName2);

    // 2. Set this container's size to match the game screen
    size = findGame()!.size;

    // 3. Create the two child background slices using the component's own size
    bg1 = SpriteComponent(
      sprite: loadedSprite1,
      size: size,
      position: Vector2(0, 0),
    );

    bg2 = SpriteComponent(
      sprite: loadedSprite2,
      size: size,
      position: Vector2(bg1.width - 1, 0), // Placed directly after bg1
    );

    // 4. Add them as children so Flame automatically renders them!
    add(bg1);
    add(bg2);
  }

  @override
  void update(double dt) {
    super.update(dt);

    // ONLY MATH HERE! Shift their X positions to LEFT every frame
    double moveBy = scrollSpeed * dt;
    bg1.x -= moveBy;
    bg2.x -= moveBy;

    checkSendBehind();
  }

  void checkSendBehind() {
    // When bg1 completely leaves the screen to the left, snap it right after bg2
    if ((bg1.x + bg1.width) <= 0) {
      bg1.x = bg2.x + bg2.width - 1;
    }

    // When bg2 completely leaves the screen to the left, snap it right after bg1
    if ((bg2.x + bg2.width) <= 0) {
      bg2.x = bg1.x + bg1.width - 1;
    }
  }
}
