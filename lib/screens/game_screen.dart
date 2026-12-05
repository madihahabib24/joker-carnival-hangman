import 'package:flutter/material.dart';

import '../data/word_data.dart';
import '../theme_controller.dart';
import '../widgets/alphabet_button.dart';
import '../widgets/forest_background.dart';
import 'result_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late WordData currentWord;

  final List<String> guessedLetters = [];

  int lives = 6;
  int score = 0;

  bool get won => currentWord.word.split('').every(guessedLetters.contains);

  bool get lost => lives <= 0;

  bool get finished => won || lost;

  @override
  void initState() {
    super.initState();
    currentWord = WordData.random();
  }

  void selectLetter(String letter) {
    if (finished || guessedLetters.contains(letter)) return;

    setState(() {
      guessedLetters.add(letter);

      if (currentWord.word.contains(letter)) {
        score += 10;
      } else {
        lives--;
      }
    });

    if (finished) {
      Future.delayed(const Duration(milliseconds: 700), () {
        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
                ResultScreen(won: won, score: score, word: currentWord.word),
          ),
        );
      });
    }
  }

  void showHint() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('💡 Hint: ${currentWord.hint}'),
        backgroundColor: const Color(0xFF9B30FF),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void changeTheme() {
    appThemeMode.value = appThemeMode.value == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final textColor = isDark ? Colors.white : const Color(0xFF42105F);

    final cardColor = isDark
        ? const Color(0xFF351050)
        : const Color(0xFFFFF4FD);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ForestBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final contentWidth = constraints.maxWidth > 650
                  ? 650.0
                  : constraints.maxWidth;

              return Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(
                    width: contentWidth,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // TOP BAR
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: const Icon(
                                  Icons.arrow_back_rounded,
                                  color: Colors.white,
                                  size: 27,
                                ),
                                style: IconButton.styleFrom(
                                  backgroundColor: const Color(0xFF9B30FF),
                                ),
                              ),

                              Text(
                                '🎪 JOKER GAME',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 19,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 2,
                                ),
                              ),

                              IconButton(
                                onPressed: changeTheme,
                                icon: Icon(
                                  isDark ? Icons.light_mode : Icons.dark_mode,
                                  color: const Color(0xFFFFD700),
                                ),
                                style: IconButton.styleFrom(
                                  backgroundColor: const Color(0xFF542080),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 7),

                          // SCORE AND LIVES
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _infoBox(
                                '⭐ SCORE',
                                '$score',
                                const Color(0xFFFFC928),
                              ),

                              Row(
                                children: List.generate(6, (index) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 2,
                                    ),
                                    child: Icon(
                                      Icons.favorite,
                                      color: index < lives
                                          ? const Color(0xFFFF3B72)
                                          : Colors.grey,
                                      size: 23,
                                    ),
                                  );
                                }),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          // MAIN GAME CARD
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: cardColor,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: const Color(0xFFFFD700),
                                width: 3,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black38,
                                  blurRadius: 12,
                                  offset: Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Text(
                                  '🤡 GUESS THE WORD 🤡',
                                  style: TextStyle(
                                    color: isDark
                                        ? const Color(0xFFFFD700)
                                        : const Color(0xFF8B20B5),
                                    fontSize: 19,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  currentWord.emoji,
                                  style: const TextStyle(fontSize: 43),
                                ),

                                const SizedBox(height: 7),

                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    currentWord.word.split('').map((letter) {
                                      return guessedLetters.contains(letter)
                                          ? '$letter '
                                          : '_ ';
                                    }).join(),
                                    style: TextStyle(
                                      fontSize: 29,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 3,
                                      color: isDark
                                          ? const Color(0xFF39FF70)
                                          : const Color(0xFF7622A5),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 7),

                                Text(
                                  'Wrong Guesses: ${6 - lives}/6',
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 7),

                                SizedBox(
                                  height: 38,
                                  child: ElevatedButton.icon(
                                    onPressed: showHint,
                                    icon: const Icon(Icons.lightbulb, size: 19),
                                    label: const Text(
                                      'GET A HINT',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFFFD700),
                                      foregroundColor: const Color(0xFF42105F),
                                      elevation: 5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 12),

                          // ALPHABET HEADING
                          Text(
                            '🎭 CHOOSE YOUR LETTER 🎭',
                            style: TextStyle(
                              color: textColor,
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1,
                            ),
                          ),

                          const SizedBox(height: 9),

                          // ALPHABET BUTTONS
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 5,
                            runSpacing: 6,
                            children: 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
                                .split('')
                                .map((letter) {
                                  final used = guessedLetters.contains(letter);

                                  final correct = currentWord.word.contains(
                                    letter,
                                  );

                                  return AlphabetButton(
                                    letter: letter,
                                    used: used,
                                    correct: correct,
                                    onTap: () => selectLetter(letter),
                                  );
                                })
                                .toList(),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            '🎈 KEEP PLAYING & HAVE FUN! ⭐',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.w900,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _infoBox(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF42105F),
              fontWeight: FontWeight.w900,
              fontSize: 12,
            ),
          ),
          const SizedBox(width: 7),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF42105F),
              fontWeight: FontWeight.w900,
              fontSize: 17,
            ),
          ),
        ],
      ),
    );
  }
}
