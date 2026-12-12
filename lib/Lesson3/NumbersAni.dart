import 'package:flame/components.dart';
import 'package:flame/game.dart';

class NumberAni extends SpriteAnimationComponent with HasGameRef<FlameGame> {
  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // 1. Load the numbers sprite sheet from assets/images/
    final image = await gameRef.images.load('numbers.png');

    // 2. Define the vertical sprite sheet animation
    animation = SpriteAnimation.fromFrameData(
      image,
      SpriteAnimationData.sequenced(
        amount: 10,                   // 10 total frames (0 through 9)
        stepTime: 0.25,               // 0.25 seconds per frame as requested
        textureSize: Vector2(30, 15), // Individual frame width & height
        amountPerRow: 1,              // Stacked vertically, so 1 frame per row
      ),
    );

    // 3. Position in the top-left corner with some padding
    position = Vector2(50, 50);
    size = Vector2(60, 30); // Scaled display size maintaining the 2:1 aspect ratio
  }
}