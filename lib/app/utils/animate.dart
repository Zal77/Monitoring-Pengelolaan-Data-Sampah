import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimateUtils {
  static Widget fadeScaleSlide(Widget child) {
    return child
        .animate()
        .fadeIn(duration: 600.ms)
        .scaleXY(
          begin: 0.8,
          end: 1.0,
          duration: 600.ms,
          curve: Curves.easeOutBack,
        )
        .slideY(begin: 0.2, end: 0, duration: 400.ms, curve: Curves.easeOut);
  }

  static Widget fadeSlideFromLeft(Widget child) {
    return child
        .animate()
        .fadeIn(duration: 600.ms)
        .slideX(
          begin: 0.2, // dari kiri ke kanan
          end: 0,
          duration: 400.ms,
          curve: Curves.easeOut,
        );
  }
}
