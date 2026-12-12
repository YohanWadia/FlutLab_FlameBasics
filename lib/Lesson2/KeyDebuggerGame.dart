import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class KeyDebuggerGame extends FlameGame with KeyboardHandler {
  final List<String> _eventLogs = [];
  late TextComponent _historyTextComponent;
  late TextComponent _activeKeysTextComponent;

  // Fixed safe max lines so it never overflows or throws layout errors
  final int maxLines = 30;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // 1. Left Box: Event History (Green)
    _historyTextComponent = TextComponent(
      text: '--- EVENT HISTORY ---\nPress any key...',
      position: Vector2(30, 30),
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.greenAccent,
          fontSize: 14, // Compact font size
          fontFamily: 'monospace',
          shadows: [
            Shadow(blurRadius: 4, color: Colors.black, offset: Offset(2, 2))
          ],
        ),
      ),
    );

    // 2. Right Box: Currently Held Down Monitor (Cyan, placed safely to the right)
    _activeKeysTextComponent = TextComponent(
      text: '🕹️ HELD DOWN:\n[None]',
      position: Vector2(400, 30), // Sits neatly to the right of the history
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.cyanAccent,
          fontSize: 16, // Compact font size
          fontFamily: 'monospace',
          shadows: [
            Shadow(blurRadius: 4, color: Colors.black, offset: Offset(2, 2))
          ],
        ),
      ),
    );

    add(_historyTextComponent);
    add(_activeKeysTextComponent);
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    // 1. Identify event type
    String eventType = 'UNKNOWN';
    if (event is KeyDownEvent) {
      eventType = 'DOWN  🟢';
    } else if (event is KeyUpEvent) {
      eventType = 'UP    🔴';
    } else if (event is KeyRepeatEvent) {
      eventType = 'REPEAT 🟡';
    }

    // 2. Get key name
    String keyName = event.logicalKey.debugName ?? 'Unknown Key';

    // 3. Add to history log
    _eventLogs.add('[$eventType] $keyName');
    if (_eventLogs.length > maxLines) {
      _eventLogs.removeAt(0); // Drop the oldest log from the top
    }

    // 4. Update the Left Panel (History)
    _historyTextComponent.text = [
      '--- EVENT HISTORY ---',
      ..._eventLogs,
    ].join('\n');

    // 5. Update the Right Panel (Active Held-Down Keys)
    String activeKeysList = keysPressed.isEmpty
        ? 'None'
        : keysPressed.map((k) => k.debugName ?? 'Key').join(', ');

    _activeKeysTextComponent.text = [
      '🕹️ HELD DOWN RIGHT NOW:',
      '------------------------',
      '[$activeKeysList]',
    ].join('\n');

    return true;
  }
}