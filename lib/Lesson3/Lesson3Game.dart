// Lesson3/Lesson3Game.dart
import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'package:flame_basics/Lesson3/JumpPhysics.dart';
import 'NumbersAni.dart';
import 'Sprite1Ani.dart';
import 'Sprite3Ani.dart';
import 'package:flame_audio/flame_audio.dart';

class Lesson3Game extends FlameGame with HasKeyboardHandlerComponents {
  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // STEP 1: Load Sprite1 demo (Sprite Sheet Animation & Flipping)
    //final spriteDemo = Sprite1Ani();

    // STEP 2: Load the continuous number counter animation in the corner
    //final spriteDemo = NumberAni();

    // JUMP PHYSICS
    final spriteDemo = JumpPhysics();

    // STEP 3: Jump Gravity and Audio
    //final spriteDemo = Sprite3Ani();


    add(spriteDemo);
  }




  @override
  void onRemove() {
    // Stop background music when leaving the game session
    FlameAudio.bgm.stop();
    super.onRemove();
  }
}