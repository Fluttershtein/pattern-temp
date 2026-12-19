import 'Observer.dart';

class TelegramSubscriber implements Observer {
  final String username;
  TelegramSubscriber(this.username);
  @override
  void update(String product, int newPrice) {
    print("Telegram ($username): $product narxi $newPrice so'm bo'ldi");
  }
}
