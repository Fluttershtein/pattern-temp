import 'Observer.dart';

class EmailSubscriber implements Observer {
  final String email;
  EmailSubscriber(this.email);
  @override
  void update(String product, int newPrice) {
    print("Email ($email): $product narxi $newPrice so'm bo'ldi");
  }
}
