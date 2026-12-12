import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'Tank.dart';
import 'Rocket.dart';

class CollisionDemo3 extends PositionComponent with HasGameRef<FlameGame>, TapCallbacks {
  TankComponent? activeTank;
  RocketComponent? activeRocket;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    size = gameRef.size;
  }

  @override
  bool onTapDown(TapDownEvent event) {print(event.localPosition.y);
    // Whenever the screen is clicked, spawn or respawn the tank and rocket pair!
    spawnTankAndRocket(event.localPosition.y);
    return true;
  }

  void spawnTankAndRocket(double targetY) {
    // Clean up old ones if they are still on screen
    activeTank?.removeFromParent();
    activeRocket?.removeFromParent();


    // Tank spawns on the left side (stationary)
    activeTank = TankComponent()
      ..position = Vector2(100, targetY);

    // Rocket spawns 500 pixels to the right, moving toward the tank
    activeRocket = RocketComponent(
      onCollisionWithTank: () {
        // When intersection is detected, make the tank disappear!
        activeTank?.removeFromParent();
        activeTank = null;
      },
    )
      ..position = Vector2(600, targetY)
      .. angle = -1.57;//-90 in radians

    add(activeTank!);
    add(activeRocket!);
  }
}