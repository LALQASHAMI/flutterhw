import 'package:flutter/material.dart';

extension ScreenSizeX on BuildContext {
  Size get screenSize => MediaQuery.of(this).size;
  double get w => screenSize.width;
  double get h => screenSize.height;

  /// مثال: ارتفاع صورة يعتمد فعليًا على عرض الشاشة (MediaQuery تأثيره واضح)
  double responsiveImageHeight({double min = 180, double max = 320}) {
    final val = w * 0.45;
    if (val < min) return min;
    if (val > max) return max;
    return val;
  }
}

extension NavX on BuildContext {
  Future<T?> pushTo<T>(Widget page) {
    return Navigator.of(this).push(MaterialPageRoute(builder: (_) => page));
  }

  void popPage<T>([T? result]) => Navigator.of(this).pop(result);
}
