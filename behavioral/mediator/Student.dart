import 'User.dart';
import 'Chat.dart';

class Student implements User {
  final String name;
  final Chat chat;
  Student(this.name, this.chat);
  @override
  void sendMessage(String message) {
    chat.sendMessage(this, "$name: $message");
  }

  @override
  void receiveMessage(String message) {
    print("$name xabar oldi: $message");
  }
}
