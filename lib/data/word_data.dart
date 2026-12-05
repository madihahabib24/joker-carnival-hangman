import 'dart:math';

class WordData {
  final String word;
  final String hint;
  final String emoji;

  const WordData({required this.word, required this.hint, required this.emoji});

  static const List<WordData> words = [
    WordData(word: 'APPLE', hint: 'A red or green fruit', emoji: '🍎'),
    WordData(word: 'TIGER', hint: 'A big striped wild animal', emoji: '🐯'),
    WordData(word: 'FLOWER', hint: 'A beautiful plant', emoji: '🌸'),
    WordData(word: 'RABBIT', hint: 'An animal with long ears', emoji: '🐰'),
    WordData(word: 'GARDEN', hint: 'A place full of plants', emoji: '🌻'),
    WordData(word: 'MONKEY', hint: 'An animal that climbs trees', emoji: '🐵'),
    WordData(word: 'BANANA', hint: 'A yellow fruit', emoji: '🍌'),
    WordData(
      word: 'BUTTERFLY',
      hint: 'An insect with colorful wings',
      emoji: '🦋',
    ),
  ];

  static WordData random() {
    return words[Random().nextInt(words.length)];
  }
}
