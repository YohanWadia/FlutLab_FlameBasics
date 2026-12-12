import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

// You can use a RectangleComponent for a solid color block
class ColorBackground extends RectangleComponent {
  Vector2 sizeParameter;
  Paint paintParameter;

  ColorBackground(this.sizeParameter, this.paintParameter)
        : super(size: sizeParameter, paint: paintParameter);

}