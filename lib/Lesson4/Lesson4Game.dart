import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'CollisionDemo1.dart';
import 'CollisionDemo3.dart';
import 'MovingTank.dart';

class Lesson4Game extends FlameGame with HasCollisionDetection, TapCallbacks, HasKeyboardHandlerComponents {
  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Start with Step 1: Hitbox Showcases
    //final collisionDemo = CollisionDemo1();

    // Start with Step 2: Hitbox when need to flip
    //final collisionDemo = MovingTank();

    // Start with Step 3: CollisionDetection
    final collisionDemo = CollisionDemo3();

    add(collisionDemo);
  }
}