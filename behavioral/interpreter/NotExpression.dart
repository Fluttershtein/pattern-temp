import 'Expression.dart';

class NotExpression implements Expression {
  final String word;
  NotExpression(this.word);
  @override
  bool interpret(String message) {
    final words = message.toLowerCase().split(
      RegExp(r'[^\p{L}\p{N}_]+', unicode: true),
    );
    return !words.contains(word.toLowerCase());
  }
}
