import 'package:flame/game.dart';
import 'package:flame/events.dart';

import 'Simple_Ui.dart';
import 'TankGame.dart';

class Lesson5Game extends FlameGame with HasCollisionDetection, HasKeyboardHandlerComponents {
  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Step 1: Simple UI
    //final lastDemo = Simple_Ui();

    // Step 2: TankGame(putting everything together)
    final lastDemo = TankGame();

    add(lastDemo);
  }
}

