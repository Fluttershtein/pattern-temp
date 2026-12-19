import 'User.dart';

abstract class Chat {
  void sendMessage(User sender, String message);
}
