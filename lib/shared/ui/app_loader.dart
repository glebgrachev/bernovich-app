import 'package:flutter/material.dart';

/// Standard visible loading indicator matching the Bernovich brand palette.
class AppLoader extends StatelessWidget {
  const AppLoader({
    super.key,
    this.size = 36.0,
    this.strokeWidth = 2.5,
    this.color = const Color(0xFFCD8882),
  });

  final double size;
  final double strokeWidth;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator(
          strokeWidth: strokeWidth,
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ),
    );
  }
}
