import 'package:flutter/material.dart';

class ForestBackground extends StatelessWidget {
  final Widget child;

  const ForestBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  const Color(0xFF18052F),
                  const Color(0xFF421078),
                  const Color(0xFF21083E),
                ]
              : [
                  const Color(0xFFFFD6EC),
                  const Color(0xFFE4C8FF),
                  const Color(0xFFFFE6A8),
                ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(top: 15, left: 15, child: _decoration('🎈', 42)),
          Positioned(top: 65, right: 20, child: _decoration('⭐', 35)),
          Positioned(top: 150, left: 25, child: _decoration('🤡', 55)),
          Positioned(top: 180, right: 25, child: _decoration('🎪', 48)),
          Positioned(bottom: 20, left: 15, child: _decoration('🎉', 38)),
          Positioned(bottom: 20, right: 15, child: _decoration('🎈', 42)),
          Positioned(bottom: 100, left: 45, child: _decoration('✨', 28)),
          Positioned(top: 100, right: 100, child: _decoration('💜', 25)),
          SafeArea(child: child),
        ],
      ),
    );
  }

  Widget _decoration(String emoji, double size) {
    return IgnorePointer(
      child: Text(
        emoji,
        style: TextStyle(
          fontSize: size,
          shadows: const [
            Shadow(color: Colors.black26, blurRadius: 8, offset: Offset(3, 4)),
          ],
        ),
      ),
    );
  }
}
