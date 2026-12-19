import 'NotExpression.dart';

void main() {
  NotExpression check = NotExpression("spam");
  for (final message in [
    "Hello everyone",
    "This is spam",
    "Welcome to Java",
    "Spam message",
  ]) {
    print("$message: ${check.interpret(message)}");
  }
}
