import 'package:flutter/material.dart';

class AlphabetButton extends StatelessWidget {
  final String letter;
  final bool used;
  final bool correct;
  final VoidCallback onTap;

  const AlphabetButton({
    super.key,
    required this.letter,
    required this.used,
    required this.correct,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color buttonColor;

    if (used) {
      buttonColor = correct ? const Color(0xFF39D353) : const Color(0xFFFF5277);
    } else {
      const colors = [
        Color(0xFFFFD700),
        Color(0xFFFF65B3),
        Color(0xFFB45CFF),
        Color(0xFF42D9FF),
        Color(0xFF83F28F),
      ];

      buttonColor = colors[letter.codeUnitAt(0) % colors.length];
    }

    final textColor = used ? const Color(0xFF321047) : const Color(0xFF321047);

    return SizedBox(
      width: 43,
      height: 43,
      child: ElevatedButton(
        onPressed: used ? null : onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          disabledBackgroundColor: buttonColor,
          foregroundColor: textColor,
          padding: EdgeInsets.zero,
          elevation: used ? 0 : 7,
          shadowColor: isDark ? Colors.black87 : const Color(0xFF542080),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(13),
            side: BorderSide(
              color: used ? Colors.white54 : const Color(0xFFFFFFFF),
              width: 2,
            ),
          ),
        ),
        child: Text(
          letter,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: textColor,
            shadows: const [
              Shadow(
                color: Colors.white54,
                blurRadius: 2,
                offset: Offset(1, 1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
