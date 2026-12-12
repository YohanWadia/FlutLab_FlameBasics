import 'package:flame/components.dart';
import 'package:flame/game.dart';

class ImageBackground extends SpriteComponent {
  final String imageFileName;
  final Vector2 sizeParameter;

  ImageBackground(this.sizeParameter, this.imageFileName)
      : super(size: sizeParameter);

  @override
  Future<void> onLoad() async {
    super.onLoad();
    // Load the sprite relative to assets/images/
    sprite = await Sprite.load(imageFileName);
  }

  // If the game window resizes, update this component's size to match
  void resize(Vector2 newSize) {
    size = newSize;
  }
}